From: "lVentus" <lVentus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IPTSD commands missing, and `/dev/ipts/0` does not exist when building with surface pro kernel
Date: Sun, 09 Jun 2024 23:17:13 +0000
Message-ID: <240612.c2156870928@nixpkgs.nixlore.dev>
In-Reply-To: <240612@nixpkgs.nixlore.dev>
References: <240612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240612#issuecomment-2156870928
X-GitHub-Login: lVentus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here's an improved version of my config.
>
> ```nix
> { lib, pkgs, ... }:
> 
> let
>   kernelVersion = lib.foldl
>     (v1: v2: if lib.versionAtLeast v1 v2 then v1 else v2)
>     "0.0"
>     (lib.attrNames (lib.filterAttrs (n: v: v == "directory") (
>       builtins.readDir <linux-surface/patches>
>     )));
> in {
>   boot.kernelPackages = pkgs.${"linuxPackages_" + lib.replaceStrings [ "." ] [ "_" ] kernelVersion};
>   boot.kernelPatches = [ {
>     name = "linux-surface-config";
>     patch = null;
>     extraStructuredConfig = with lib.kernel; {
>       STAGING_MEDIA = yes;
>       FUNCTION_ERROR_INJECTION = yes;
>     };
>     extraConfig = lib.replaceStrings [ "CONFIG_" "=" ] [ "" " " ] (lib.readFile (
>       <linux-surface> + "/configs/surface-${kernelVersion}.config"
>     ));
>   } ] ++ map (pname: {
>     name = "linux-surface-${pname}";
>     patch = <linux-surface> + "/patches/${kernelVersion}/${pname}.patch";
>   }) [
>     "0001-surface3-oemb"
>     "0002-mwifiex"
>     "0003-ath10k"
>     "0004-ipts"
>     "0005-ithc"
>     "0006-surface-sam-over-hid"
>     "0007-surface-button"
>     "0008-surface-typecover"
>     "0009-surface-shutdown"
>     "0010-surface-gpe"
>     "0011-cameras"
>     "0012-amd-gpio"
>     "0013-rtc"
>   ];
> 
>   hardware.sensor.iio.enable = lib.mkDefault true;
> 
>   environment.systemPackages = with pkgs; [ surface-control ];
>   users.groups.surface-control = { };
>   services.udev.packages = [
>     pkgs.iptsd
>     pkgs.surface-control
>   ];
>   systemd.packages = [
>     pkgs.iptsd
>   ];
> 
>   nixpkgs.overlays = [
>     (self: super: {
>       libwacom = self.callPackage (self.path + "/pkgs/development/libraries/libwacom/surface.nix") {
>         inherit (super) libwacom;
>       };
>     })
>   ];
> }
> ```
>
> Make sure to use `nixos-rebuild -I linux-surface=/path/to/linux-surface` or use some other way of populating `<linux-surface>`. Maybe someone should adapt this in nixos-hardware but I'm not sure there's a way to use `<linux-surface>` there. cc @Mic92

How should I set config of iptsd now?I tried services.iptsd.Touch.DisableOnPalm = true;
Seems doesn't work.
I found that, I should calibrate iptsd, but iptsd-calibrate is commond not found.
I can't run any commonds above, neither.
And I am confused. There are multiple version of iptsd.
I tried your config, the pkgs.iptsd, but when I use rnote or xournalpp, touchscreen will be blocked, only stylus works.
And I don't know how to set it right.
How should I exactly do? Please help, thank you.
