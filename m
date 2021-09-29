From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ubootRaspberryPi4: backport fix for C0 revisions
Date: Wed, 29 Sep 2021 09:43:16 +0000
Message-ID: <139865.patch.e2cca12aa546@nixpkgs.nixlore.dev>
In-Reply-To: <139865@nixpkgs.nixlore.dev>
References: <139865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139865/commits/e2cca12aa546372f2fe43e8d6360aee40d41b69c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport a (yet unmerged) patch that allows NixOS to boot correctly on new Pi4 boards using the BCM2711C0 SoC. Revert this when the patch is available in mainline U-Boot.
---
 pkgs/misc/uboot/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 71f3e13fc906..6c1f1a9c498f 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -109,6 +109,15 @@ let
     } // extraMeta;
   } // removeAttrs args [ "extraMeta" ]);
 
+  # Make U-Boot forward some important settings from the firmware-provided FDT. Fixes booting on BCM2711C0 boards.
+  # See also: https://github.com/NixOS/nixpkgs/issues/135828
+  # Source: https://patchwork.ozlabs.org/project/uboot/patch/20210822143656.289891-1-sjoerd@collabora.com/
+  pi4ExtraPatches = [
+    (fetchpatch {
+      url = "https://patchwork.ozlabs.org/series/259129/mbox/";
+      sha256 = "04x55a62a5p4mv0ddpx7dnsh5pnx46vibnq8cry7hgwf4krl64gl";
+    })
+  ];
 in {
   inherit buildUBoot;
 
@@ -355,12 +364,14 @@ in {
   ubootRaspberryPi4_32bit = buildUBoot {
     defconfig = "rpi_4_32b_defconfig";
     extraMeta.platforms = ["armv7l-linux"];
+    extraPatches = pi4ExtraPatches;
     filesToInstall = ["u-boot.bin"];
   };
 
   ubootRaspberryPi4_64bit = buildUBoot {
     defconfig = "rpi_4_defconfig";
     extraMeta.platforms = ["aarch64-linux"];
+    extraPatches = pi4ExtraPatches;
     filesToInstall = ["u-boot.bin"];
   };
 
