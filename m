From: "takov751" <40316768+takov751@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] uboot: 2022.10 -> 2023.01
Date: Tue, 28 Feb 2023 11:07:20 +0000
Message-ID: <218789.patch.23459169a9b2@nixpkgs.nixlore.dev>
In-Reply-To: <218789@nixpkgs.nixlore.dev>
References: <218789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218789/commits/23459169a9b2f3726e9093f7bc1040e82950a2b3
X-GitHub-Login: takov751
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/uboot/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index a36005872500..f3501cac348a 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -23,10 +23,11 @@
 }:
 
 let
-  defaultVersion = "2022.10";
+  defaultVersion = "2023.01";
   defaultSrc = fetchurl {
     url = "ftp://ftp.denx.de/pub/u-boot/u-boot-${defaultVersion}.tar.bz2";
-    hash = "sha256-ULRIKlBbwoG6hHDDmaPCbhReKbI1ALw1xQ3r1/pGvfg=";
+    hash = "sha256-aUI7rTgPiaCRZjbonm3L0uRRLVhDCNki0QOdHkMxlQ8=";
+    #sha256 = "69423bad380f89a0916636e89e6dcbd2e4512d584308d922d1039d1e4331950f";
   };
   buildUBoot = lib.makeOverridable ({
     version ? null
@@ -46,12 +47,12 @@ let
     src = if src == null then defaultSrc else src;
 
     patches = [
-      ./0001-configs-rpi-allow-for-bigger-kernels.patch
+      #./0001-configs-rpi-allow-for-bigger-kernels.patch
 
       # Make U-Boot forward some important settings from the firmware-provided FDT. Fixes booting on BCM2711C0 boards.
       # See also: https://github.com/NixOS/nixpkgs/issues/135828
       # Source: https://patchwork.ozlabs.org/project/uboot/patch/20210822143656.289891-1-sjoerd@collabora.com/
-      ./0001-rpi-Copy-properties-from-firmware-dtb-to-the-loaded-.patch
+      #./0001-rpi-Copy-properties-from-firmware-dtb-to-the-loaded-.patch
     ] ++ extraPatches;
 
     postPatch = ''
@@ -467,7 +468,7 @@ in {
   };
 
   ubootRaspberryPi4_64bit = buildUBoot {
-    defconfig = "rpi_4_defconfig";
+    defconfig = "rpi_arm64_defconfig";
     extraMeta.platforms = ["aarch64-linux"];
     filesToInstall = ["u-boot.bin"];
   };
