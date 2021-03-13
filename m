From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aarch64 stage-static-gcc-10.2.0 fails with missing assembler.
Date: Sat, 13 Mar 2021 23:56:29 +0000
Message-ID: <116260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116260
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Off of nixpkgs/master rebuilding for a rpi3 on an x86_64 with binfmt_misc emulation on, the build fails during gcc bootstrapping with a missing assembler:

```

checking whether a default linker was specified... yes (/nix/store/3sjd4y2rdvxn9yqa33vqv9rqi1f23vha-aarch64-unknown-linux-gnu-binutil
s-wrapper-2.35.1/bin/aarch64-unknown-linux-gnu-ld)
configure: error: cannot execute: /nix/store/3sjd4y2rdvxn9yqa33vqv9rqi1f23vha-aarch64-unknown-linux-gnu-binutils-wrapper-2.35.1/bin/a
arch64-unknown-linux-gnu-as: check --with-as or env. var. DEFAULT_ASSEMBLER
yes
```

**To Reproduce**
Steps to reproduce the behavior:

On an x86_64 host, with:

``` 
boot.binfmt.emulatedSystems = [ "aarch64-linux" "armv7l-linux" ];
```

Try and deploy a `configuration.nix` of:

```
{ config, pkgs, lib, ... }:
{
  boot.loader.grub.enable = false;
  boot.loader.raspberryPi = {
    enable = true;
    version = 3;
    uboot.enable = true;
  };

  boot.kernelParams = ["cma=32M" "console=tty0" ];
  boot.kernelPackages = pkgs.linuxPackages_rpi3;

  hardware.enableRedistributableFirmware = true;
  hardware.firmware = [ pkgs.wireless-regdb ];

  fileSystems = {
    "/boot/firmware" = {
      device = "/dev/disk/by-label/FIRMWARE";
      fsType = "vfat";
      options = [ "nofail" "noauto" ];
    };
    "/" = {
      device = "/dev/disk/by-label/NIXOS_SD";
      fsType = "ext4";
    };
  };

  swapDevices = [ { device = "/swapfile"; size = 8192; } ];

  nixpkgs.crossSystem = { config = "aarch64-unknown-linux-gnu"; system = "aarch64-linux"; };
  nixpkgs.localSystem = { config = "aarch64-unknown-linux-gnu"; system = "aarch64-linux"; };

  environment.systemPackages = with pkgs; [
    libraspberrypi vim git htop tmux picocom i2c-tools lsof gpio-utils libgpiod
  ];

  # image minimization
  environment.noXlibs = lib.mkForce true;
  services.xserver.enable = false;
  services.xserver.desktopManager.xterm.enable = lib.mkForce false;
  services.udisks2.enable = lib.mkForce false;
  security.polkit.enable = lib.mkForce false;
  boot.supportedFilesystems = lib.mkForce [ "vfat" ];
  i18n.supportedLocales = lib.mkForce [ (config.i18n.defaultLocale + "/UTF-8") ];
  system.stateVersion = "20.09";
}
```

using:

```
NIXOS_CONFIG=$PWD/configuration.nix nixos-rebuild boot --build-host localhost --target-host root@xxx
```

**Expected behavior**

Should build and deploy image to host xxx

**Metadata**

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.84, NixOS, 21.05.git.fff6312e4c0M (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201205_a5d85d0`
 - nixpkgs: `/etc/nixos/nixpkgs`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116260
