From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IPTSD commands missing, and `/dev/ipts/0` does not exist when building with surface pro kernel
Date: Fri, 14 Jul 2023 13:21:46 +0000
Message-ID: <240612.c1635859341@nixpkgs.nixlore.dev>
In-Reply-To: <240612@nixpkgs.nixlore.dev>
References: <240612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240612#issuecomment-1635859341
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I currently use:
```nix
{ lib, pkgs, ... }:

{
  boot.kernelPackages = pkgs.linuxPackages_6_4;
  boot.kernelPatches = [ {
    name = "linux-surface-config";
    patch = null;
    extraStructuredConfig = with lib.kernel; {
      STAGING_MEDIA = yes;
      FUNCTION_ERROR_INJECTION = yes;
    };
    extraConfig = lib.replaceStrings [ "CONFIG_" "=" ] [ "" " " ] (lib.readFile
      /home/foobar/linux-surface/configs/surface-6.4.config
    );
  } ] ++ map (pname: {
    name = "linux-surface-${pname}";
    patch = /home/foobar/linux-surface/patches/6.4/${pname}.patch;
  }) [
    "0001-surface3-oemb"
    "0002-mwifiex"
    "0003-ath10k"
    "0004-ipts"
    "0005-ithc"
    "0006-surface-sam-over-hid"
    "0007-surface-button"
    "0008-surface-typecover"
    "0009-surface-shutdown"
    "0010-surface-gpe"
    "0011-cameras"
    "0012-amd-gpio"
    "0013-rtc"
  ];

  environment.systemPackages = with pkgs; [
    surface-control
  ];
  services.udev.packages = [
    pkgs.iptsd
    pkgs.surface-control
  ];
  systemd.packages = [
    pkgs.iptsd
  ];

  nixpkgs.overlays = [
    (self: super: {
      libwacom = self.callPackage (self.path + "/pkgs/development/libraries/libwacom/surface.nix") {
        inherit (super) libwacom;
      };
    })
  ];
}
```
where `/home/foobar/linux-surface` is a checkout of https://github.com/linux-surface/linux-surface.
You will have to comment out `CONFIG_IPC_CLASSES=y` in `/home/foobar/linux-surface/configs/surface-6.4.config`.
cc @mexisme
