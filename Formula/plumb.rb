class Plumb < Formula
  desc "Top-down verifier for physical correspondence, observational constraints, and explicit assumption lineage"
  homepage "https://plumb-lang.sh"
  version "0.0.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/sprajs/plumb/releases/download/v0.0.1/plumb-aarch64-apple-darwin.tar.xz"
      sha256 "90a18f25954300d717006e73b0c6c7f54bfbf42ddbb2b1256395bcae622191ac"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sprajs/plumb/releases/download/v0.0.1/plumb-x86_64-apple-darwin.tar.xz"
      sha256 "cd48204a45c94ba173467119ffb869c4f6b06eca29c89bc78aec10e08c3231a3"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/sprajs/plumb/releases/download/v0.0.1/plumb-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "9e41764e1a0f98c3cdd0e61697fd1abb4f7dc9b36a8aa8eac0e1d3149180a96d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sprajs/plumb/releases/download/v0.0.1/plumb-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "b6b652bd737d6de4f022f14876f8dae5c9b6297526715f4a334304874335403b"
    end
  end
  license "BSD-3-Clause"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-pc-windows-gnu": {},
    "aarch64-unknown-linux-gnu": {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static": {},
    "x86_64-apple-darwin": {},
    "x86_64-pc-windows-gnu": {},
    "x86_64-unknown-linux-gnu": {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static": {}
  }

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "plumb"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "plumb"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "plumb"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "plumb"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
