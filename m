From: "Andrew Abbott" <andrew@mirx.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] ubootRockPro64: build SPI image
Date: Sat, 20 Nov 2021 02:44:30 +0000
Message-ID: <146725.patch.1b365f530b7d@nixpkgs.nixlore.dev>
In-Reply-To: <146725@nixpkgs.nixlore.dev>
References: <146725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146725/commits/1b365f530b7d285e75b6a7d60f0316efa3067f91
X-GitHub-Login: mirrexagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In addition to the existing SD/eMMC U-Boot TPL/SPL image (idbloader.img),
build an SPI-compatible image (spi-idbloader.img).

On the ROCKPro64, spi-idbloader.img needs to be at offset 0x0 in the
SPI flash, and u-boot.itb (U-Boot proper) needs to be at 0x60000.
This value comes from comes from `u-boot,spl-payload-offset` in
`arch/arm/dts/rk3399-rockpro64-u-boot.dtsi`, see
https://source.denx.de/u-boot/u-boot/-/blob/v2021.10/arch/arm/dts/rk3399-rockpro64-u-boot.dtsi#L14

One way to flash this is:
- Prepare a GPT-formatted SD card, with a single FAT32 partition
  starting at sector 32768 (to leave space for U-Boot before it).
- Put spi-idbloader.img and u-boot.itb on the FAT32 partition.
- Write U-Boot to the SD card as per
  https://nixos.wiki/wiki/NixOS_on_ARM/PINE64_ROCKPro64
- Plug the SD card into the ROCKPro64 and boot.
- Press any key during boot to stop autoboot.
- Run these commands at the U-Boot prompt:

sf probe
load mmc 1 $kernel_addr_r spi-idbloader.img
sf update $kernel_addr_r 0 $filesize
load mmc 1 $kernel_addr_r u-boot.itb
sf update $kernel_addr_r 0x60000 $filesize
reset

If all went well, the board will boot into U-Boot from the SPI flash.

Other references:
- https://source.denx.de/u-boot/u-boot/-/blob/v2021.10/doc/board/rockchip/rockchip.rst
- https://github.com/sigmaris/u-boot/wiki/RockPro64-boot-sequence
---
 pkgs/misc/uboot/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index d431f62c06d1..56bf03477353 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -434,7 +434,10 @@ in {
     defconfig = "rockpro64-rk3399_defconfig";
     extraMeta.platforms = ["aarch64-linux"];
     BL31="${armTrustedFirmwareRK3399}/bl31.elf";
-    filesToInstall = [ "u-boot-rockchip.bin" "u-boot.itb" "idbloader.img" ];
+    filesToInstall = [ "u-boot-rockchip.bin" "u-boot.itb" "idbloader.img" "spi-idbloader.img" ];
+    postBuild = ''
+      ./tools/mkimage -n rk3399 -T rkspi -d tpl/u-boot-tpl.bin:spl/u-boot-spl.bin spi-idbloader.img
+    '';
   };
 
   ubootROCPCRK3399 = buildUBoot {
