From: "angaz" <angaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bcachefs installation media seems broken
Date: Wed, 12 Jul 2023 14:40:59 +0000
Message-ID: <243080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243080
X-GitHub-Login: angaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I try to boot a custom bcachefs iso created from the [wiki instructions](https://nixos.wiki/wiki/Bcachefs), it boots to a solid cursor, and never gets anywhere. There's no systemd logs, no screen to select the boot mode, nothing. I don't know what the problem is. But I am able to boot from the same config using an older image which I built a few months ago.

### Steps To Reproduce
Steps to reproduce the behavior:
1. create `iso.nix` with
```
# This module defines a small NixOS installation CD. It does not
# contain any graphical stuff.
{ config, pkgs, lib, ... }:
{
  imports = [
    # Currently fails to build due to ZFS incompatibility with bcachefs
    #<nixpkgs/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix>
    <nixpkgs/nixos/modules/installer/cd-dvd/installation-cd-minimal-new-kernel-no-zfs.nix>
  ];
  boot.supportedFilesystems = [ "bcachefs" ];
  # kernelPackages already defined in installation-cd-minimal-new-kernel-no-zfs.nix
  boot.kernelPackages = lib.mkOverride 0 pkgs.linuxPackages_testing_bcachefs;
  isoImage.squashfsCompression = "gzip -Xcompression-level 1";
}
```
2. Build the image: `# nix-build '<nixpkgs/nixos>' -A config.system.build.isoImage -I nixos-config=iso.nix`
3. Copy to flash drive.
4. Try to boot, gets stuck with solid cursor on the screen.

If anyone had any ideas, I'll be willing to try them.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243080
