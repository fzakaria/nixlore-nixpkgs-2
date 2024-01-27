From: "misumisumi" <misumisumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pentablet: Unify packages?
Date: Sat, 27 Jan 2024 11:46:54 +0000
Message-ID: <213263.c1913130606@nixpkgs.nixlore.dev>
In-Reply-To: <213263@nixpkgs.nixlore.dev>
References: <213263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213263#issuecomment-1913130606
X-GitHub-Login: misumisumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw this suggestion and made [some modifications](https://github.com/sochotnicky/nixpkgs/commit/6ae74f5a167f7cf771d1ac87292fe479b0257782#r137902851).

I also created `nixosModule`.
`nixosModules` now creates a path under `/var/lib` and copies the config.

I've confirmed that it works without using buildFHSEnv (i.e. just an unwrapped derivation), but consider continuing to use it if it's a good solution for your configuration path.

Also, regarding the name of the package and module, `xp-pen-tablet` may be a good name, similar to ArchLinux's AUR.

- nixosModule

```nix
{ config, pkgs, lib, ... }:
with lib;
let
  cfg = config.services.xserver.xp-pentablet;
  dataDir = "/var/lib/xppenconf";
in
{
  options = {
    services.xserver.xp-pentablet = {
      enable = mkOption {
        type = types.bool;
        default = false;
        description = lib.mdDoc ''
          Whether to enable the xp-pen-tablet.
        '';
      };
    };
  };
  config = mkIf cfg.enable {
    hardware.uinput.enable = true;

    environment.systemPackages = [ pkgs.xp-pentablet ]; # provides xsetwacom

    services.udev.packages = [ pkgs.xp-pentablet ];

    system.activationScripts.xp-pentablet-config.text = ''
      install -m 755 -d "${dataDir}/conf/xppen"
      find ${pkgs.xp-pentablet}/usr/lib/pentablet/conf -type f | while read -r file; do
        if [ ! -f ${dataDir}/conf/$(basename ''${file}) ]; then
          install -m 666 "''${file}" "${dataDir}/conf/xppen/$(basename ''${file})"
        fi
      done
    '';
  };
}
```
