From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 B+ can't boot with latest kernel 5.7.19
Date: Wed, 30 Dec 2020 11:24:04 +0000
Message-ID: <97064.c752429198@nixpkgs.nixlore.dev>
In-Reply-To: <97064@nixpkgs.nixlore.dev>
References: <97064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97064#issuecomment-752429198
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a quick heads-up that I was able to boot Linux 5.10.2 on the Raspberry Pi 3 with the following patch:

File rpi.nix
```
{ lib, pkgs, config, modulesPath, ... }:

let
  uboot = pkgs.buildUBoot rec {
    defconfig = "rpi_3_defconfig";
    extraMeta.platforms = ["aarch64-linux"];
    filesToInstall = ["u-boot.bin"];
    version = "2021.01-rc4";
    src = pkgs.fetchurl {
      url = "ftp://ftp.denx.de/pub/u-boot/u-boot-${version}.tar.bz2";
      sha256 = "1f7qzz8nfrvi8r77h07mspl7xrc3br9rhb1njj9ylfm5cli19jg4";
    };
    patches = [ ./0001-configs-rpi-allow-for-bigger-kernels.patch ];
    enableParallelBuilding = true;
  };

in {
  imports = [
    (modulesPath + "/installer/cd-dvd/sd-image.nix")
  ];

  boot.loader.grub.enable = false;
  boot.loader.generic-extlinux-compatible.enable = true;
  boot.kernelPackages = pkgs.linuxPackages_latest;
  boot.initrd.availableKernelModules = [
    # Allows early (earlier) modesetting for the Raspberry Pi
    "vc4" "bcm2835_dma" "i2c_bcm2835"
  ];
  boot.consoleLogLevel = lib.mkDefault 7;

  sdImage = {
    populateFirmwareCommands = let
      configTxt = pkgs.writeText "config.txt" ''
        kernel=u-boot-rpi.bin

        # Boot in 64-bit mode.
        arm_64bit=1

        # U-Boot used to need this to work, regardless of whether UART is actually used or not.
        # TODO: check when/if this can be removed.
        enable_uart=1

        # Prevent the firmware from smashing the framebuffer setup done by the mainline kernel
        # when attempting to show low-voltage or overtemperature warnings.
        avoid_warnings=1
      '';
      in ''
        (cd ${pkgs.raspberrypifw}/share/raspberrypi/boot && cp bootcode.bin fixup*.dat start*.elf $NIX_BUILD_TOP/firmware/)
        cp ${uboot}/u-boot.bin firmware/u-boot-rpi.bin
        cp ${configTxt} firmware/config.txt
      '';
    populateRootCommands = ''
      mkdir -p ./files/boot
      ${config.boot.loader.generic-extlinux-compatible.populateCmd} -c ${config.system.build.toplevel} -d ./files/boot
    '';
  };

  documentation.enable = false;
  networking.hostName = "hifipi";
  networking.interfaces.eth0.useDHCP = true;

  system.stateVersion = "21.03";
}
```
File 0001-configs-rpi-allow-for-bigger-kernels.patch
```
From 3c6b7c0922370e9d0c1705706e7c47dcd234e6c8 Mon Sep 17 00:00:00 2001
From: =?UTF-8?q?Milan=20P=C3=A4ssler?= <milan@petabyte.dev>
Date: Wed, 30 Dec 2020 11:49:16 +0100
Subject: [PATCH] configs/rpi: allow for bigger kernels

---
 include/configs/rpi.h | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/include/configs/rpi.h b/include/configs/rpi.h
index 834f1cd2..b63ee96f 100644
--- a/include/configs/rpi.h
+++ b/include/configs/rpi.h
@@ -163,10 +163,10 @@
    "fdt_high=" FDT_HIGH "\0" \
    "initrd_high=" INITRD_HIGH "\0" \
    "kernel_addr_r=0x00080000\0" \
-   "scriptaddr=0x02400000\0" \
-   "pxefile_addr_r=0x02500000\0" \
-   "fdt_addr_r=0x02600000\0" \
-   "ramdisk_addr_r=0x02700000\0"
+   "scriptaddr=0x02c00000\0" \
+   "pxefile_addr_r=0x02d00000\0" \
+   "fdt_addr_r=0x02e00000\0" \
+   "ramdisk_addr_r=0x02f00000\0"

 #if CONFIG_IS_ENABLED(CMD_MMC)
    #define BOOT_TARGET_MMC(func) \
--
2.29.2
```
Build using nixpkgs be0b453d7c7eee2090962c9a83749b024ff9acf5 and write to sd:
```
nix build -f "<nixpkgs/nixos>" config.system.build.sdImage --system aarch64-linux -I nixos-config=rpi.nix -I nixpkgs=https://github.com/nixos/nixpkgs/archive/be0b453d7c7eee2090962c9a83749b024ff9acf5.tar.gz
pv result/sd-image/nixos-sd-image-21.03pre-git-aarch64-linux.img.zst | zstd -d | sudo dd of=/dev/sdX bs=1M oflag=dsync
```
