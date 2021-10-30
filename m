From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The NixOS SD image cannot be cross-compiled
Date: Sat, 30 Oct 2021 18:00:30 +0000
Message-ID: <106759.c955570415@nixpkgs.nixlore.dev>
In-Reply-To: <106759@nixpkgs.nixlore.dev>
References: <106759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106759#issuecomment-955570415
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZFS is now broken.

This builds now though:
```Nix
{ lib, pkgs, ... }:

{
  imports = [
    <nixpkgs/nixos/modules/installer/sd-card/sd-image-armv7l-multiplatform-installer.nix>
  ];

  boot.kernelPackages = lib.mkForce pkgs.linuxPackages;

  # Everything but ZFS
  boot.supportedFilesystems = lib.mkForce [ "btrfs" "reiserfs" "vfat" "f2fs" "xfs" "ntfs" "cifs" "ext4" "vfat" ];

  nixpkgs = {
    crossSystem = lib.systems.examples.armv7l-hf-multiplatform;
    localSystem = { system = "x86_64-linux"; };
  };
}
```
