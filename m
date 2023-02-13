From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request for vscode-extensions.ms-vscode-remote.remote-containers
Date: Mon, 13 Feb 2023 16:37:32 +0000
Message-ID: <182397.c1428259159@nixpkgs.nixlore.dev>
In-Reply-To: <182397@nixpkgs.nixlore.dev>
References: <182397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182397#issuecomment-1428259159
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With
```nix
{
  # …
  environment.systemPackages = with pkgs; let
    vscodiumExtensions = (with vscode-extensions; [
      # …
    ]) ++ vscode-utils.extensionsFromVscodeMarketplace [
      # …
      {
        publisher = "ms-vscode-remote";
        name = "remote-containers";
        version = "0.269.0";
        sha256 = "sha256-8HY46AKbAU5W01BN4iwCUSFqTXfRbC937Gy0kvPTmn4=";
      }
    ];
    vscodium-with-extensions = pkgs.vscode-with-extensions.override {
      vscode = vscodium;
      vscodeExtensions = vscodiumExtensions;
    };
    vscode-with-extensions = pkgs.vscode-with-extensions.override {
      vscodeExtensions = vscodiumExtensions;
    };
  in [
    # …
    vscodium-with-extensions
    vscode-with-extensions
    # …
  ];
  # …
}
```
in `/etc/nixos/configuration.nix`, development containers work for me in VSCode 1.75.0, but not in VSCodium 1.75.0. (The latter might be expected, see microsoft/vscode-remote-release#1925.)

Output of `nix-info -m`:
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.91, NixOS, 23.05 (Stoat), 23.05pre451903.5a350a8f31b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixos"`
 - channels(das-g): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
