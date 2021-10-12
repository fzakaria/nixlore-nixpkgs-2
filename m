From: "zeratax" <zeratax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos rebuild fails with "No space left on device"
Date: Tue, 12 Oct 2021 21:46:48 +0000
Message-ID: <141417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141417
X-GitHub-Login: zeratax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Running `nixos-rebuild switch` consistently fails with the error: _"No space left on device"_

I have about 40gb of space, I use btrfs so it's not a lack of inodes and it doesn't fail during the build process, so probably also not a lack of tmpfs space?

i recorded it here:
[![asciicast](https://asciinema.org/a/Ob5dQTIIM5vFpJzce9W1wZ79z.svg?)](https://asciinema.org/a/Ob5dQTIIM5vFpJzce9W1wZ79z)

at 32s you can see the disk is suddenly full instantly and then empty again, idk how that is possible?

### Steps to reproduce

- `nixos-rebuild switch`

## Technical details

parts of my configuration related to the filesystem:
```nix
# hardware-configuration.nix
{ config, lib, pkgs, ... }:

{
imports =
    [ <nixos-hardware/common/pc/ssd>
      <nixos-hardware/common/pc/laptop>
      <nixos-hardware/common/cpu/intel>
      <nixos-hardware/common/gpu/amd>
      <nixpkgs/nixos/modules/installer/scan/not-detected.nix>
    ];

  boot.initrd.availableKernelModules = [ "xhci_pci" "ehci_pci" "ahci" "usb_storage" "sd_mod" "rtsx_pci_sdmmc" ];
  boot.initrd.kernelModules = [ "dm-snapshot" ];
  boot.kernelModules = [ "kvm-intel" ];
  boot.extraModulePackages = [ ];

  fileSystems."/" =
    { device = "/dev/disk/by-uuid/1e2f6a2a-9b6f-4042-a213-d39c1f87c683";
      fsType = "btrfs";
      options = [ "subvol=@" ];
    };

  fileSystems."/home" =
    { device = "/dev/disk/by-uuid/1e2f6a2a-9b6f-4042-a213-d39c1f87c683";
      fsType = "btrfs";
      options = [ "subvol=@home" ];
    };

  fileSystems."/boot" =
    { device = "/dev/disk/by-uuid/DFE0-CD33";
      fsType = "vfat";
    };

  swapDevices =
    [ { device = "/dev/disk/by-uuid/35ee3087-2732-4fb8-a3b5-5b9cd63a3f57"; }
    ];

  nix.maxJobs = lib.mkDefault 4;
  powerManagement.cpuFreqGovernor = lib.mkDefault "powersave";
}
```
```nix
#bootloader.nix
{ config, pkgs, ... }:

{
  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.initrd.kernelModules = [ "dm-snapshot" ];
  boot.initrd.luks.devices."enc-pv".device = "/dev/disk/by-uuid/44327e45-a4bb-4bdd-8c98-d4f3d34f07eb";
  boot.cleanTmpDir = true;
  boot.kernelModules = [ "dm-snapshot" ];
}
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.37, NixOS, 21.11pre292293.84aa23742f6 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.11`
 - channels(root): `"nixos-21.05.3761.93ca5ab64f7, nixos-hardware, nixos-unstable-21.11pre320922.ee084c02040"`
 - channels(motoko): `"home-manager-21.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141417
