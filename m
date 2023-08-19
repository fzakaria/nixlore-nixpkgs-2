From: "Nicholas Sielicki" <nix@opensource.nslick.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uboot: restrict rpi kernel size patch to rpi uboot builds
Date: Sat, 19 Aug 2023 23:11:17 +0000
Message-ID: <250268.patch.fb6202f89623@nixpkgs.nixlore.dev>
In-Reply-To: <250268@nixpkgs.nixlore.dev>
References: <250268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250268/commits/fb6202f89623d2eb7e17c8f49818953130696312
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS maintains a uboot patch for the raspberry pi which enables
larger kernels to be loaded. (background: [1,2])

Prior to this commit, this patch was applied to all callers of
buildUBoot, regardless of whether it was relevant for that specific
board. buildUBoot already accepts an argument `extraPatches' for
board-specific patches, so use this mechanism to patch the raspberry
pi uboot builds instead.

Without this change, passing a different `src' argument to
buildUBoot (ie: pointing at upstream uboot or at a board-specific
fork) becomes highly brittle as the patch will not usually apply
cleanly.

[1]: github.com/NixOS/nixpkgs/pull/139825
[2]: github.com/NixOS/nixpkgs/issues/97064

Signed-off-by: Nicholas Sielicki <nix@opensource.nslick.com>
---
 pkgs/misc/uboot/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index ce4e18b656ad..5760bf8f4552 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -29,6 +29,9 @@ let
     url = "https://ftp.denx.de/pub/u-boot/u-boot-${defaultVersion}.tar.bz2";
     hash = "sha256-a2pIWBwUq7D5W9h8GvTXQJIkBte4AQAqn5Ryf93gIdU=";
   };
+  rpiOnlyPatches = [
+    ./0001-configs-rpi-allow-for-bigger-kernels.patch
+  ];
   buildUBoot = lib.makeOverridable ({
     version ? null
   , src ? null
@@ -46,9 +49,7 @@ let
 
     src = if src == null then defaultSrc else src;
 
-    patches = [
-      ./0001-configs-rpi-allow-for-bigger-kernels.patch
-    ] ++ extraPatches;
+    patches = extraPatches;
 
     postPatch = ''
       patchShebangs tools
@@ -436,42 +437,49 @@ in {
   ubootRaspberryPi = buildUBoot {
     defconfig = "rpi_defconfig";
     extraMeta.platforms = ["armv6l-linux"];
+    extraPatches = rpiOnlyPatches;
     filesToInstall = ["u-boot.bin"];
   };
 
   ubootRaspberryPi2 = buildUBoot {
     defconfig = "rpi_2_defconfig";
     extraMeta.platforms = ["armv7l-linux"];
+    extraPatches = rpiOnlyPatches;
     filesToInstall = ["u-boot.bin"];
   };
 
   ubootRaspberryPi3_32bit = buildUBoot {
     defconfig = "rpi_3_32b_defconfig";
     extraMeta.platforms = ["armv7l-linux"];
+    extraPatches = rpiOnlyPatches;
     filesToInstall = ["u-boot.bin"];
   };
 
   ubootRaspberryPi3_64bit = buildUBoot {
     defconfig = "rpi_3_defconfig";
     extraMeta.platforms = ["aarch64-linux"];
+    extraPatches = rpiOnlyPatches;
     filesToInstall = ["u-boot.bin"];
   };
 
   ubootRaspberryPi4_32bit = buildUBoot {
     defconfig = "rpi_4_32b_defconfig";
     extraMeta.platforms = ["armv7l-linux"];
+    extraPatches = rpiOnlyPatches;
     filesToInstall = ["u-boot.bin"];
   };
 
   ubootRaspberryPi4_64bit = buildUBoot {
     defconfig = "rpi_4_defconfig";
     extraMeta.platforms = ["aarch64-linux"];
+    extraPatches = rpiOnlyPatches;
     filesToInstall = ["u-boot.bin"];
   };
 
   ubootRaspberryPiZero = buildUBoot {
     defconfig = "rpi_0_w_defconfig";
     extraMeta.platforms = ["armv6l-linux"];
+    extraPatches = rpiOnlyPatches;
     filesToInstall = ["u-boot.bin"];
   };
 
