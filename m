From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos boot rpi: add rpi4uefi+grub as rpi4 bootldr
Date: Wed, 10 Feb 2021 21:34:43 +0000
Message-ID: <112681.c777051741@nixpkgs.nixlore.dev>
In-Reply-To: <112681@nixpkgs.nixlore.dev>
References: <112681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112681#issuecomment-777051741
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Come to think it, there's actually a much easier way to do this, with no module needed:

```nix
{ config, lib, pkgs, modulesPath, ... }:

{
  config = {
    boot = {
      loader.grub.enable = true;
      loader.grub.configurationLimit = 5;
      loader.grub.devices = [ "nodev" ];
      loader.grub.efiSupport = true;
      loader.grub.efiInstallAsRemovable = true;
      loader.grub.zfsSupport = true;
      loader.grub.extraFiles = {
        "RPI_EFI.fd" = "${pkgs.rpi4-uefi}/RPI_EFI.fd";
        "config.txt" = "${pkgs.rpi4-uefi}/config.txt";
        "fixup4.dat" = "${pkgs.rpi4-uefi}/fixup4.dat";
        "start4.elf" = "${pkgs.rpi4-uefi}/start4.elf";

        "bcm2711-rpi-4-b.dtb" = "${pkgs.rpi4-uefi}/bcm2711-rpi-4-b.dtb";
        "bcm2711-rpi-400.dtb" = "${pkgs.rpi4-uefi}/bcm2711-rpi-400.dtb";
        "bcm2711-rpi-cm4.dtb" = "${pkgs.rpi4-uefi}/bcm2711-rpi-cm4.dtb";
      };
    };
  };
}

```
