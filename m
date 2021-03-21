From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_000/100]_GNOME:_3.38_=E2=86=92_40?=
Date: Sun, 21 Mar 2021 00:46:36 +0000
Message-ID: <117081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117081
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://help.gnome.org/misc/release-notes/40.0/
https://forty.gnome.org/

Fixes: https://github.com/NixOS/nixpkgs/issues/116252

**The changes are reasonably tested but there might be [a regression with fingerprint readers](https://github.com/NixOS/nixpkgs/pull/117081#issuecomment-828232633). If you have one, we would appreciate if you could [help debug it](https://github.com/NixOS/nixpkgs/pull/117081#issuecomment-828356484).**

~~Currently, mostly update script changes and updates produced by it are included. Feel free to test packages, send fixup commits against the branch or [read changelogs](https://github.com/jtojnar/what-changed) and point out possible problems.~~

- [x] gtkmm, glibmm, libsigcxx, libsoup, gtksourceview, libgda, lasem are new parallel-installable series ~~so do not bump them for now.~~

https://hydra.nixos.org/jobset/nixpkgs/gnome#tabs-evaluations

## How to test

1. Clone the nixpkgs repo and checkout the `gnome-40` branch
2. Save the following NixOS configuration file
configuration.nix
```nix
{ pkgs, config, ... }: {
  environment.systemPackages = with pkgs; [
    gdb
    binutils # readelf
    file
    htop
    less
    git
    rr
    gnomeExtensions.gsconnect
    dfeet
  ];
  environment.enableDebugInfo = true;
  services.xserver = {
    enable = true;
    layout = "cz";
    xkbVariant = "qwerty";

    displayManager.gdm = {
      enable = true;
      debug = true;
    };

    desktopManager.xterm.enable = false;
    desktopManager.gnome3 = {
      enable = true;
      debug = true;
      flashback = {
        enableMetacity = true;
      };
    };
  };

  services.gnome3.core-developer-tools.enable = true;
  services.gnome3.games.enable = true;
  services.openssh.enable = true;
  programs.gpaste.enable = true;
  users.mutableUsers = false;

  users.extraUsers.jtojnar = {
    isNormalUser = true;
    uid = 1000;
    extraGroups = [ "wheel" "networkmanager" ];
    password = "holandaise";
    openssh.authorizedKeys.keys = ["ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQDYbOlZydfRRCGCT08wdtPcpfSrgxMc6weDx3NcWrnMpVgxnMs3HozzkaS/hbcZUocn7XbCOyaxEd1O8Fuaw4JXpUBcMetpPXkQC+bZHQ3YsZZyzVgCXFPRF88QQj0nR7YVE1AeAifjk3TCODstTxit868V1639/TVIi5y5fC0/VbYG2Lt4AadNH67bRv8YiO3iTsHQoZPKD1nxA7yANHCuw38bGTHRhsxeVD+72ThbsYSZeA9dBrzACpEdnwyXclaoyIOnKdN224tu4+4ytgH/vH/uoUfL8SmzzIDvwZ4Ba2yHhZHs5iwsVjTvLe7jjE6I1u8qY7X8ofnanfNcsmz/ jtojnar@kaiser"];
  };
  nixpkgs.config.allowAliases = false;

  virtualisation.qemu.options = [ "-device intel-hda -device hda-duplex" ];
  virtualisation.memorySize = 2048;
  virtualisation.diskSize = 8048;
}
```
3. Run the following command (do not forget to adjust the path to the nixpkgs checkout and the configuration):
	- On NixOS: `env NIX_PATH=nixpkgs=$HOME/Projects/nixpkgs:nixos-config=path/to/configuration.nix nixos-rebuild build-vm`
	- Outside NixOS: `env NIX_PATH=nixpkgs=$HOME/Projects/nixpkgs:nixos-config=path/to/configuration.nix nix-shell -p '(nixos {}).nixos-rebuild' --run 'nixos-rebuild build-vm'`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/117081
base-commit: d8ac07dd6b0db89172643af973d1d4a627e0ede3
