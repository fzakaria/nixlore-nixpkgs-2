From: "alex8065" <alex8065@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: qcow2 aarch64 image, vte-aarch64 fails to build
Date: Tue, 16 May 2023 02:10:02 +0000
Message-ID: <232138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232138
X-GitHub-Login: alex8065
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `configuration.nix`
```configuration.nix
{ config, pkgs, lib, ... }:
let inherit lib;
in {
  imports = [
    <nixpkgs/nixos/modules/profiles/qemu-guest.nix>
    <nixpkgs/nixos/modules/profiles/minimal.nix>
    <nixpkgs/nixos/modules/profiles/headless.nix>
  ];

  config = {
    boot.loader.grub.enable = true;
    boot.growPartition = true;
    boot.loader.grub.device = "/dev/vda";
    boot.loader.timeout = 1;


    fileSystems."/" = {
      device = "/dev/disk/by-label/nixos";
      fsType = "ext4";
      autoResize = true;
    };

    boot.loader.grub.extraConfig = ''
      serial --unit=0 --speed=115200 --word=8 --parity=no --stop=1
      terminal_input --append serial
      terminal_output --append serial
    '';

    boot.kernelParams = [ "console=ttyS0,115200" ];

    networking.useDHCP = false;
    networking.useNetworkd = false;
    networking.interfaces.enp1s0.useDHCP = true;

    programs.less.enable = true;
    programs.ssh.startAgent = true;

    services.openssh.enable = true;

    sound.enable = false;
    hardware.pulseaudio.enable = false;

    security.polkit.enable = false;

  };
}
```
`build-qcow2.nix`
```build-qcow2.nix
{ config, lib, pkgs, ... }:

{
  imports =
    [
      ./configuration.nix
    ];

  system.build.qcow2 = import <nixpkgs/nixos/lib/make-disk-image.nix> {
    inherit lib config;
    pkgs = import <nixpkgs> {
      inherit (pkgs);
      crossSystem = (import <nixpkgs/lib>).systems.examples.aarch64-multiplatform;
      localSystem = (import <nixpkgs/lib>).systems.examples.gnu64;
    }; # ensure we use the regular qemu-kvm package
    format = "qcow2";
    additionalSpace = "2048M";
    configFile = pkgs.writeText "configuration.nix"
      ''
        {
          imports = [ ./configuration.nix ];
        }
      '';
  };
}
```
2. Run
```bash
nix-build '<nixpkgs/nixos>' -A config.system.build.qcow2 --arg configuration "{ imports = [ ./build-qcow2.nix ]; }" --argstr system aarch64-linux
```
### Build log

https://gist.github.com/alex8065/d9cc81fa764f6a0899bd96b16930f21a

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.110, NixOS, 22.11 (Raccoon), 22.11.4091.a08e061a4ee`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(x): `""`
 - channels(root): `"home-manager-22.05.tar.gz, nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos````

---
GitHub: https://github.com/NixOS/nixpkgs/issues/232138
