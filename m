From: "Andrew Abbott" <andrew@mirx.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] ubootRockPro64: Install u-boot-rockchip.bin
Date: Sat, 20 Nov 2021 02:44:29 +0000
Message-ID: <146725.patch.664cc4373c00@nixpkgs.nixlore.dev>
In-Reply-To: <146725@nixpkgs.nixlore.dev>
References: <146725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146725/commits/664cc4373c00004d91c0dfe86c0925c6556816de
X-GitHub-Login: mirrexagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a combined TPL+SPL+U-Boot Proper SD/MMC image, to be flashed to
sector 64 of an SD card or eMMC module, eg.

sudo dd if=u-boot-rockchip.bin of=/dev/sdX seek=64

The old idbloader.img and u-boot.itb files are still produced.

See:
- The Flashing section of https://source.denx.de/u-boot/u-boot/-/blob/v2021.10/doc/board/rockchip/rockchip.rst
- The commit that introduced this: https://source.denx.de/u-boot/u-boot/-/commit/79030a486128bdb6888059113711a6ae66ff89c5
---
 pkgs/misc/uboot/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 2d234aa9e003..d431f62c06d1 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -424,7 +424,6 @@ in {
   };
 
   ubootRockPro64 = buildUBoot {
-    extraMakeFlags = [ "all" "u-boot.itb" ];
     extraPatches = [
       # https://patchwork.ozlabs.org/project/uboot/list/?series=237654&archive=both&state=*
       (fetchpatch {
@@ -435,7 +434,7 @@ in {
     defconfig = "rockpro64-rk3399_defconfig";
     extraMeta.platforms = ["aarch64-linux"];
     BL31="${armTrustedFirmwareRK3399}/bl31.elf";
-    filesToInstall = [ "u-boot.itb" "idbloader.img"];
+    filesToInstall = [ "u-boot-rockchip.bin" "u-boot.itb" "idbloader.img" ];
   };
 
   ubootROCPCRK3399 = buildUBoot {
