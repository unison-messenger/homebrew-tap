class YuchatCli < Formula
  desc "YuChat from the terminal"
  homepage "https://yuchat.ai"
  url "https://downloads.yuchat.ai/cli/1.1.0/yuchat-cli-1.1.0-macos-arm64.tar.gz"
  version "1.1.0"
  sha256 "f48b57863ce5f555f1dcddf0a1fbb518cd727bf0ca23e088a1beb52d10fbc70f"

  depends_on arch: :arm64
  depends_on macos: :monterey

  def install
    bin.install "yuchat"
  end

  test do
    assert_match "yuchat version #{version}", shell_output("#{bin}/yuchat --version")
  end
end
