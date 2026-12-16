{ pkgs
, ...
}: {

  homebrew = {
    enable = true;
    onActivation = {
      autoUpdate = true;
      # Homebrew 7 removed `brew bundle --cleanup` (and nix-darwin's
      # cleanup = "uninstall" emits the older removed flag), so no automatic cleanup.
      cleanup = "none";
      upgrade = true;
    };

    taps = [
      "platformsh/tap"
      "aws/tap"
      "nikitabobko/tap"
    ];

    brews = [
      "docker-credential-helper"
      "argocd"
      "dnsmasq"
      "grpcurl"
      "exiftool"
      "azure-cli"
      "mysql-client"
    ];

    casks = [
      "rancher"
    ];
  };
}
