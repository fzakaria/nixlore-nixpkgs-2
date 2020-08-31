From: "shadowrylander" <shadowrylander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: 0.8.4 -> 2.0.0-rc1
Date: Mon, 31 Aug 2020 16:52:29 +0000
Message-ID: <96432.c683900740@nixpkgs.nixlore.dev>
In-Reply-To: <96432@nixpkgs.nixlore.dev>
References: <96432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96432#issuecomment-683900740
X-GitHub-Login: shadowrylander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my current config for the ISO, built using `nix-build -A config.system.build.isoImage -I nixos-config=modules/installer/cd-dvd/installation-cd-graphical-gnome.nix default.nix`:
```nix
# This module defines a NixOS installation CD that contains GNOME.

{ config, lib, pkgs, ... }:

with lib;

{
  imports = [ ./installation-cd-graphical-base.nix ];

  nixpkgs.overlays = [ (import ../../../../../zfsBackports.nix) ];
  # boot.kernelPackages = pkgs.linuxPackages_zen;
  environment.systemPackages = with pkgs; [ vscodium zfsUnstable black python38 rsync etcher kitty bat exa diskus git nixops sd tmux byobu neovim curl wget xz woeusb ];
  # boot.initrd.kernelModules = [ "zfsUnstable" ];
  # boot.initrd.availableKernelModules = [ "zfsUnstable" ];
  # boot.initrd.supportedFilesystems = [ "zfsUnstable" "xfs" "btrfs" "ext4" "fat" "vfat" ];
  # boot.supportedFilesystems = [ "zfsUnstable" "xfs" "btrfs" "ext4" "fat" "vfat" ];
  # boot.zfs.enableUnstable = true;
  # boot.extraModulePackages = with config.boot.kernelPackages; [ zfsUnstable ];

  isoImage.edition = "gnome";

  services.xserver.desktopManager.gnome3.enable = true;

  services.xserver.displayManager = {
    gdm = {
      enable = true;
      # autoSuspend makes the machine automatically suspend after inactivity.
      # It's possible someone could/try to ssh'd into the machine and obviously
      # have issues because it's inactive.
      # See:
      # * https://github.com/NixOS/nixpkgs/pull/63790
      # * https://gitlab.gnome.org/GNOME/gnome-control-center/issues/22
      autoSuspend = false;
    };
    autoLogin = {
      enable = true;
      user = "nixos";
    };
  };

}
```
