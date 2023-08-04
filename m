From: "plmercereau" <plmercereau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Aarch64 SD images missing pi-zero-2.dtb file require to boot.
Date: Fri, 04 Aug 2023 09:40:18 +0000
Message-ID: <216886.c1665327724@nixpkgs.nixlore.dev>
In-Reply-To: <216886@nixpkgs.nixlore.dev>
References: <216886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216886#issuecomment-1665327724
X-GitHub-Login: plmercereau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [PR with a newer version of uboot](https://github.com/NixOS/nixpkgs/pull/227947) has been merged to `nixpkgs`, but it unfortunately does not solve the problem for me.

I created a small module that copies the right uboot file, creates a swap partition and allows to add options to the firmware configuration. [Here's the gist](https://gist.github.com/plmercereau/0c8e6ed376dc77617a7231af319e3d29).

Eventually my config looks like this:
```nix
{ config, lib, pkgs, ... }:
{
  imports = [
    <nixpkgs/nixos/modules/installer/sd-card/sd-image-aarch64-installer.nix>
    ./sd-image.nix
  ];
  system.stateVersion = "23.11";

  # Pi Zero 2 struggles to work without swap
  sdImage.swap.enable = true;
  sdImage.extraFirmwareConfig = {
    # Give up VRAM for more Free System Memory
    # - Disable camera which automatically reserves 128MB VRAM
    start_x = 0;
    # - Reduce allocation of VRAM to 16MB minimum for non-rotated (32MB for rotated)
    gpu_mem = 16;
  };
  # bzip2 compression takes loads of time with emulation, skip it. Enable this if you're low on space.
  sdImage.compressImage = false;

  networking = {
    interfaces."wlan0".useDHCP = true;
    wireless = {
      enable = true;
      interfaces = [ "wlan0" ];
      networks = {
        "<ssid>" = {
          psk = "<ssid-key>";
        };
      };
    };
  };

  # Enable OpenSSH out of the box.
  services.sshd.enable = true;

  # NTP time sync.
  services.timesyncd.enable = true;

}
```
