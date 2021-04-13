From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/27] uboot: Move Amlogic builds into their own file
Date: Tue, 13 Apr 2021 21:46:48 +0000
Message-ID: <119371.patch.172ccbf08da1@nixpkgs.nixlore.dev>
In-Reply-To: <119371@nixpkgs.nixlore.dev>
References: <119371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119371/commits/172ccbf08da170c6b0662c65d9db4ffa3ad67097
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/uboot/amlogic.nix     | 93 +++++++++++++++++++++++++++++++++
 pkgs/misc/uboot/default.nix     | 83 +----------------------------
 pkgs/top-level/all-packages.nix |  8 ++-
 3 files changed, 100 insertions(+), 84 deletions(-)
 create mode 100644 pkgs/misc/uboot/amlogic.nix

diff --git a/pkgs/misc/uboot/amlogic.nix b/pkgs/misc/uboot/amlogic.nix
new file mode 100644
index 000000000000..3b41170b4c87
--- /dev/null
+++ b/pkgs/misc/uboot/amlogic.nix
@@ -0,0 +1,93 @@
+{ buildUBoot
+, armTrustedFirmwareS905
+, firmwareOdroidC2
+, firmwareOdroidC4
+, buildPackages
+}:
+
+# The Amlogic builds of U-Boot are more involved than the usual other simpler 
+# upstream U-Boot builds.
+#
+# Amlogic uses a set of signed binary firmware files as an initial boot stage,
+# and there is no Free Libre or Open source replacement available.
+
+{
+  ubootOdroidC2 = buildUBoot {
+    defconfig = "odroid-c2_defconfig";
+
+    postBuild = ''
+      # BL301 image needs at least 64 bytes of padding after it to place
+      # signing headers (with amlbootsig)
+      truncate -s 64 bl301.padding.bin
+      cat ${firmwareOdroidC2}/bl301.bin bl301.padding.bin > bl301.padded.bin
+
+      # The downstream fip_create tool adds a custom TOC entry with UUID
+      # AABBCCDD-ABCD-EFEF-ABCD-12345678ABCD for the BL301 image. It turns out
+      # that the firmware blob does not actually care about UUIDs, only the
+      # order the images appear in the file. Because fiptool does not know
+      # about the BL301 UUID, we would have to use the --blob option, which adds
+      # the image to the end of the file, causing the boot to fail. Instead, we
+      # take advantage of the fact that UUIDs are ignored and just put the
+      # images in the right order with the wrong UUIDs. In the command below,
+      # --tb-fw is really --scp-fw and --scp-fw is the BL301 image.
+      #
+      # See https://github.com/afaerber/meson-tools/issues/3 for more
+      # information.
+      ${buildPackages.armTrustedFirmwareTools}/bin/fiptool create \
+        --align 0x4000 \
+        --tb-fw ${firmwareOdroidC2}/bl30.bin \
+        --scp-fw bl301.padded.bin \
+        --soc-fw ${armTrustedFirmwareS905}/bl31.bin \
+        --nt-fw u-boot.bin \
+        fip.bin
+      cat ${firmwareOdroidC2}/bl2.package fip.bin > boot_new.bin
+      ${buildPackages.meson-tools}/bin/amlbootsig boot_new.bin u-boot.img
+
+      dd if=u-boot.img of=u-boot.bin bs=512 skip=96
+    '';
+
+    filesToInstall = [
+      "u-boot.bin"
+      "${firmwareOdroidC2}/sd_fusing.sh" "${firmwareOdroidC2}/bl1.bin.hardkernel"
+    ];
+    extraMeta.platforms = ["aarch64-linux"];
+  };
+
+  ubootOdroidC4 = buildUBoot {
+    defconfig = "odroid-c4_defconfig";
+
+    postBuild = ''
+      ${buildPackages.meson64-tools}/bin/pkg --type bl30 --output bl30_new.bin \
+        ${firmwareOdroidC4}/bl30.bin ${firmwareOdroidC4}/bl301.bin
+      ${buildPackages.meson64-tools}/bin/pkg --type bl2 --output bl2_new.bin \
+        ${firmwareOdroidC4}/bl2.bin ${firmwareOdroidC4}/acs.bin
+
+      ${buildPackages.meson64-tools}/bin/bl30sig --input bl30_new.bin \
+        --output bl30_new.bin.g12a.enc --level v3
+      ${buildPackages.meson64-tools}/bin/bl3sig --input  bl30_new.bin.g12a.enc \
+        --output bl30_new.bin.enc --level v3 --type bl30
+      ${buildPackages.meson64-tools}/bin/bl3sig --input ${firmwareOdroidC4}/bl31.img \
+        --output bl31.img.enc --level v3 --type bl31
+      ${buildPackages.meson64-tools}/bin/bl3sig --input u-boot.bin --compress lz4 \
+        --output bl33.bin.enc --level v3 --type bl33 --compress lz4
+      ${buildPackages.meson64-tools}/bin/bl2sig --input bl2_new.bin \
+        --output bl2.n.bin.sig
+
+      ${buildPackages.meson64-tools}/bin/bootmk --output u-boot.bin \
+        --bl2 bl2.n.bin.sig --bl30 bl30_new.bin.enc --bl31 bl31.img.enc --bl33 bl33.bin.enc \
+        --ddrfw1 ${firmwareOdroidC4}/ddr4_1d.fw \
+        --ddrfw2 ${firmwareOdroidC4}/ddr4_2d.fw \
+        --ddrfw3 ${firmwareOdroidC4}/ddr3_1d.fw \
+        --ddrfw4 ${firmwareOdroidC4}/piei.fw \
+        --ddrfw5 ${firmwareOdroidC4}/lpddr4_1d.fw \
+        --ddrfw6 ${firmwareOdroidC4}/lpddr4_2d.fw \
+        --ddrfw7 ${firmwareOdroidC4}/diag_lpddr4.fw \
+        --ddrfw8 ${firmwareOdroidC4}/aml_ddr.fw \
+        --ddrfw9 ${firmwareOdroidC4}/lpddr3_1d.fw \
+        --level v3
+    '';
+
+    filesToInstall = [ "u-boot.bin" "${firmwareOdroidC4}/sd_fusing.sh"];
+    extraMeta.platforms = ["aarch64-linux"];
+  };
+}
diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 2701addf5393..6b9414e3d53b 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -11,12 +11,10 @@
 , armTrustedFirmwareAllwinner
 , armTrustedFirmwareRK3328
 , armTrustedFirmwareRK3399
-, armTrustedFirmwareS905
-, firmwareOdroidC2
-, firmwareOdroidC4
 , buildPackages
 }:
 
+# For Amlogic U-Boot builds, look at the `amlogic.nix` expression.
 let
   defaultVersion = "2021.01";
   defaultSrc = fetchurl {
@@ -206,85 +204,6 @@ in {
     filesToInstall = ["u-boot-dtb.img" "SPL"];
   };
 
-  ubootOdroidC2 = buildUBoot {
-    defconfig = "odroid-c2_defconfig";
-
-    postBuild = ''
-      # BL301 image needs at least 64 bytes of padding after it to place
-      # signing headers (with amlbootsig)
-      truncate -s 64 bl301.padding.bin
-      cat ${firmwareOdroidC2}/bl301.bin bl301.padding.bin > bl301.padded.bin
-
-      # The downstream fip_create tool adds a custom TOC entry with UUID
-      # AABBCCDD-ABCD-EFEF-ABCD-12345678ABCD for the BL301 image. It turns out
-      # that the firmware blob does not actually care about UUIDs, only the
-      # order the images appear in the file. Because fiptool does not know
-      # about the BL301 UUID, we would have to use the --blob option, which adds
-      # the image to the end of the file, causing the boot to fail. Instead, we
-      # take advantage of the fact that UUIDs are ignored and just put the
-      # images in the right order with the wrong UUIDs. In the command below,
-      # --tb-fw is really --scp-fw and --scp-fw is the BL301 image.
-      #
-      # See https://github.com/afaerber/meson-tools/issues/3 for more
-      # information.
-      ${buildPackages.armTrustedFirmwareTools}/bin/fiptool create \
-        --align 0x4000 \
-        --tb-fw ${firmwareOdroidC2}/bl30.bin \
-        --scp-fw bl301.padded.bin \
-        --soc-fw ${armTrustedFirmwareS905}/bl31.bin \
-        --nt-fw u-boot.bin \
-        fip.bin
-      cat ${firmwareOdroidC2}/bl2.package fip.bin > boot_new.bin
-      ${buildPackages.meson-tools}/bin/amlbootsig boot_new.bin u-boot.img
-
-      dd if=u-boot.img of=u-boot.bin bs=512 skip=96
-    '';
-
-    filesToInstall = [
-      "u-boot.bin"
-      "${firmwareOdroidC2}/sd_fusing.sh" "${firmwareOdroidC2}/bl1.bin.hardkernel"
-    ];
-    extraMeta.platforms = ["aarch64-linux"];
-  };
-
-  ubootOdroidC4 = buildUBoot {
-    defconfig = "odroid-c4_defconfig";
-
-    postBuild = ''
-      ${buildPackages.meson64-tools}/bin/pkg --type bl30 --output bl30_new.bin \
-        ${firmwareOdroidC4}/bl30.bin ${firmwareOdroidC4}/bl301.bin
-      ${buildPackages.meson64-tools}/bin/pkg --type bl2 --output bl2_new.bin \
-        ${firmwareOdroidC4}/bl2.bin ${firmwareOdroidC4}/acs.bin
-
-      ${buildPackages.meson64-tools}/bin/bl30sig --input bl30_new.bin \
-        --output bl30_new.bin.g12a.enc --level v3
-      ${buildPackages.meson64-tools}/bin/bl3sig --input  bl30_new.bin.g12a.enc \
-        --output bl30_new.bin.enc --level v3 --type bl30
-      ${buildPackages.meson64-tools}/bin/bl3sig --input ${firmwareOdroidC4}/bl31.img \
-        --output bl31.img.enc --level v3 --type bl31
-      ${buildPackages.meson64-tools}/bin/bl3sig --input u-boot.bin --compress lz4 \
-        --output bl33.bin.enc --level v3 --type bl33 --compress lz4
-      ${buildPackages.meson64-tools}/bin/bl2sig --input bl2_new.bin \
-        --output bl2.n.bin.sig
-
-      ${buildPackages.meson64-tools}/bin/bootmk --output u-boot.bin \
-        --bl2 bl2.n.bin.sig --bl30 bl30_new.bin.enc --bl31 bl31.img.enc --bl33 bl33.bin.enc \
-        --ddrfw1 ${firmwareOdroidC4}/ddr4_1d.fw \
-        --ddrfw2 ${firmwareOdroidC4}/ddr4_2d.fw \
-        --ddrfw3 ${firmwareOdroidC4}/ddr3_1d.fw \
-        --ddrfw4 ${firmwareOdroidC4}/piei.fw \
-        --ddrfw5 ${firmwareOdroidC4}/lpddr4_1d.fw \
-        --ddrfw6 ${firmwareOdroidC4}/lpddr4_2d.fw \
-        --ddrfw7 ${firmwareOdroidC4}/diag_lpddr4.fw \
-        --ddrfw8 ${firmwareOdroidC4}/aml_ddr.fw \
-        --ddrfw9 ${firmwareOdroidC4}/lpddr3_1d.fw \
-        --level v3
-    '';
-
-    filesToInstall = [ "u-boot.bin" "${firmwareOdroidC4}/sd_fusing.sh"];
-    extraMeta.platforms = ["aarch64-linux"];
-  };
-
   ubootOdroidXU3 = buildUBoot {
     defconfig = "odroid-xu3_defconfig";
     extraMeta.platforms = ["armv7l-linux"];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 935033a34d70..ca649b580bd7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20714,8 +20714,6 @@ in
     ubootJetsonTK1
     ubootNanoPCT4
     ubootNovena
-    ubootOdroidC2
-    ubootOdroidC4
     ubootOdroidXU3
     ubootOrangePiPc
     ubootOrangePiZeroPlus2H5
@@ -20744,6 +20742,12 @@ in
     ubootWandboard
     ;
 
+  # Upstream U-Boot, for Amlogic
+  inherit (callPackage ../misc/uboot/amlogic.nix {})
+    ubootOdroidC2
+    ubootOdroidC4
+  ;
+
   # Hardkernel Odroid devices firmware:
   inherit (callPackage ../misc/uboot/hardkernel-firmware.nix {})
     firmwareOdroidC2
