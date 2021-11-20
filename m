From: "Andrew Abbott" <andrew@mirx.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] ubootRock64: Install u-boot-rockchip.bin
Date: Sat, 20 Nov 2021 02:44:32 +0000
Message-ID: <146725.patch.9e340c65de96@nixpkgs.nixlore.dev>
In-Reply-To: <146725@nixpkgs.nixlore.dev>
References: <146725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146725/commits/9e340c65de96691129092882118a6a20eb5349b4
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
index 35fbcf021d81..b0808a2624bd 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -395,11 +395,10 @@ in {
   };
 
   ubootRock64 = buildUBoot {
-    extraMakeFlags = [ "all" "u-boot.itb" ];
     defconfig = "rock64-rk3328_defconfig";
     extraMeta.platforms = [ "aarch64-linux" ];
     BL31="${armTrustedFirmwareRK3328}/bl31.elf";
-    filesToInstall = [ "u-boot.itb" "idbloader.img"];
+    filesToInstall = [ "u-boot-rockchip.bin" "u-boot.itb" "idbloader.img" ];
   };
 
   ubootRockPro64 = buildUBoot {
