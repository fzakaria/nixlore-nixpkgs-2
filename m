From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] installation-cd: Build Graphical ISOs for aarch64
Date: Sun, 28 Aug 2022 12:20:31 +0000
Message-ID: <188619.c1229445642@nixpkgs.nixlore.dev>
In-Reply-To: <188619@nixpkgs.nixlore.dev>
References: <188619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188619#issuecomment-1229445642
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw, I tested this by creating my-iso-image.nix with the following contents (based on [this guide](https://nixos.org/guides/building-bootable-iso-image.html)):
```
{ pkgs, modulesPath, lib, ... }: {
  imports = [
    "${modulesPath}/installer/cd-dvd/installation-cd-graphical-plasma5-new-kernel.nix"
  ];

  boot.supportedFilesystems = lib.mkForce [ "btrfs" "reiserfs" "vfat" "f2fs" "xfs" "ntfs" "cifs" ];
}
```
and then running
```
nixos-generate --format iso --configuration ./my-iso-image.nix -o result 
```
I then dd'd the result to an SD Card:
```
sudo dd if=result/iso/nixos-22.11.git.75f15399cc2-aarch64-linux.iso of=/dev/XXX status=progress
```
booted from the SD Card, and choose the graphical installer option from the boot menu.
