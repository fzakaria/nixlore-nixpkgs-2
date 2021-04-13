From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/27] buildUBootMesonG12A: Init common builder for some Amlogic boards
Date: Tue, 13 Apr 2021 21:46:56 +0000
Message-ID: <119371.patch.be33eb1e72db@nixpkgs.nixlore.dev>
In-Reply-To: <119371@nixpkgs.nixlore.dev>
References: <119371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119371/commits/be33eb1e72db8fa577e64190ae0b081604dc3551
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/uboot/amlogic.nix     | 140 +++++++++++++++++++++-----------
 pkgs/top-level/all-packages.nix |   1 +
 2 files changed, 93 insertions(+), 48 deletions(-)

diff --git a/pkgs/misc/uboot/amlogic.nix b/pkgs/misc/uboot/amlogic.nix
index 022d857e795a..1bfa1998ea48 100644
--- a/pkgs/misc/uboot/amlogic.nix
+++ b/pkgs/misc/uboot/amlogic.nix
@@ -14,8 +14,98 @@
 # Amlogic uses a set of signed binary firmware files as an initial boot stage,
 # and there is no Free Libre or Open source replacement available.
 
+# Identifying the SoC family
+#
+# The "linux-meson" development community wiki will tell you which family the
+# SoC for your board is using.
+#
+#  - https://linux-meson.com/doku.php#target_hardware
+#
+# Additionally, the build instructions generally hint at it through the binary
+# tools names, e.g. `aml_encrypt_gxl` is for `GXL`.
+
+let
+  # Recognizable by the use of `aml_encrypt_g12a` or `aml_encrypt_g12b`
+  buildUBootMesonG12A = { FIPDIR, ... } @ args: buildUBoot ({
+    nativeBuildInputs = [
+      libfaketime
+      meson64-tools
+    ];
+
+    postBuild = ''
+      meson64-pkg --type bl30 --output bl30_new.bin \
+        $FIPDIR/bl30.bin $FIPDIR/bl301.bin
+
+      meson64-pkg --type bl2 --output bl2_new.bin \
+        $FIPDIR/bl2.bin $FIPDIR/acs.bin
+
+      meson64-bl30sig --input bl30_new.bin \
+        --output bl30_new.bin.g12a.enc --level v3
+
+      meson64-bl3sig --input  bl30_new.bin.g12a.enc \
+        --output bl30_new.bin.enc --level v3 --type bl30
+
+      meson64-bl3sig --input $FIPDIR/bl31.img \
+        --output bl31.img.enc --level v3 --type bl31
+
+      # The lz4 compression here introduces a timestamp in the build.
+      faketime -f "1970-01-01 00:00:01" \
+      meson64-bl3sig --input u-boot.bin --compress lz4 \
+        --output bl33.bin.enc --level v3 --type bl33 --compress lz4
+
+      meson64-bl2sig --input bl2_new.bin \
+        --output bl2.n.bin.sig
+
+      bootmk_args=(
+        --bl2 bl2.n.bin.sig
+        --bl30 bl30_new.bin.enc
+        --bl31 bl31.img.enc
+        --bl33 bl33.bin.enc
+
+        --ddrfw1 $FIPDIR/ddr4_1d.fw
+        --ddrfw2 $FIPDIR/ddr4_2d.fw
+        --ddrfw3 $FIPDIR/ddr3_1d.fw
+        --ddrfw4 $FIPDIR/piei.fw
+        --ddrfw5 $FIPDIR/lpddr4_1d.fw
+        --ddrfw6 $FIPDIR/lpddr4_2d.fw
+        --ddrfw7 $FIPDIR/diag_lpddr4.fw
+      )
+
+      # ddrfw 8 through 9, according to U-Boot documentation, are not always
+      # present.
+
+      if test -e $FIPDIR/aml_ddr.fw; then
+        bootmk_args+=( --ddrfw8 $FIPDIR/aml_ddr.fw )
+      fi
+
+      if test -e $FIPDIR/lpddr3_1d.fw; then
+        bootmk_args+=( --ddrfw9 $FIPDIR/lpddr3_1d.fw )
+      fi
+
+      bootmk_args+=( --level v3 )
+
+      meson64-bootmk --output u-boot.bin \
+        "''${bootmk_args[@]}"
+
+      # Help out the user a little.
+      cat > README.md <<EOF
+      The boot firmware is installed in the "unused" space after the MBR.
+
+          $ dd if=u-boot.bin of=... conv=fsync,notrunc bs=512 seek=1
+      EOF
+    '';
+
+    filesToInstall = [ "u-boot.bin" "README.md" ];
+    extraMeta.platforms = ["aarch64-linux"];
+  } // args);
+in
 {
+  inherit buildUBootMesonG12A;
+
   ubootOdroidC2 = buildUBoot {
+    # Amlogic S905 / GXBB
+    # This uses a bespoke build because while it's GXBB, the binaries from the
+    # vendor are not as expected.
     defconfig = "odroid-c2_defconfig";
 
     nativeBuildInputs = [
@@ -86,55 +176,9 @@
     extraMeta.platforms = ["aarch64-linux"];
   };
 
-  ubootOdroidC4 = buildUBoot {
+  ubootOdroidC4 = buildUBootMesonG12A {
+    # Amlogic S905X3 / SM1, G12A compatible build
     defconfig = "odroid-c4_defconfig";
-
     FIPDIR = "${firmwareOdroidC4}";
-
-    nativeBuildInputs = [
-      libfaketime
-      meson64-tools
-    ];
-
-    postBuild = ''
-      meson64-pkg --type bl30 --output bl30_new.bin \
-        $FIPDIR/bl30.bin $FIPDIR/bl301.bin
-
-      meson64-pkg --type bl2 --output bl2_new.bin \
-        $FIPDIR/bl2.bin $FIPDIR/acs.bin
-
-      meson64-bl30sig --input bl30_new.bin \
-        --output bl30_new.bin.g12a.enc --level v3
-
-      meson64-bl3sig --input  bl30_new.bin.g12a.enc \
-        --output bl30_new.bin.enc --level v3 --type bl30
-
-      meson64-bl3sig --input $FIPDIR/bl31.img \
-        --output bl31.img.enc --level v3 --type bl31
-
-      # The lz4 compression here introduces a timestamp in the build.
-      faketime -f "1970-01-01 00:00:01" \
-      meson64-bl3sig --input u-boot.bin --compress lz4 \
-        --output bl33.bin.enc --level v3 --type bl33 --compress lz4
-
-      meson64-bl2sig --input bl2_new.bin \
-        --output bl2.n.bin.sig
-
-      meson64-bootmk --output u-boot.bin \
-        --bl2 bl2.n.bin.sig --bl30 bl30_new.bin.enc --bl31 bl31.img.enc --bl33 bl33.bin.enc \
-        --ddrfw1 $FIPDIR/ddr4_1d.fw \
-        --ddrfw2 $FIPDIR/ddr4_2d.fw \
-        --ddrfw3 $FIPDIR/ddr3_1d.fw \
-        --ddrfw4 $FIPDIR/piei.fw \
-        --ddrfw5 $FIPDIR/lpddr4_1d.fw \
-        --ddrfw6 $FIPDIR/lpddr4_2d.fw \
-        --ddrfw7 $FIPDIR/diag_lpddr4.fw \
-        --ddrfw8 $FIPDIR/aml_ddr.fw \
-        --ddrfw9 $FIPDIR/lpddr3_1d.fw \
-        --level v3
-    '';
-
-    filesToInstall = [ "u-boot.bin" ];
-    extraMeta.platforms = ["aarch64-linux"];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0148e6d868dc..3fd30beee2b0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20744,6 +20744,7 @@ in
 
   # Upstream U-Boot, for Amlogic
   inherit (callPackage ../misc/uboot/amlogic.nix {})
+    buildUBootMesonG12A
     ubootOdroidC2
     ubootOdroidC4
   ;
