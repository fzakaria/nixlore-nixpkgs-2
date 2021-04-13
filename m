From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/27] buildUBootMesonGXL: Init common builder for some Amlogic boards
Date: Tue, 13 Apr 2021 21:47:01 +0000
Message-ID: <119371.patch.6c51f543eba5@nixpkgs.nixlore.dev>
In-Reply-To: <119371@nixpkgs.nixlore.dev>
References: <119371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119371/commits/6c51f543eba535bb6d503c1d830771fe18603010
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/uboot/amlogic.nix     | 69 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  1 +
 2 files changed, 70 insertions(+)

diff --git a/pkgs/misc/uboot/amlogic.nix b/pkgs/misc/uboot/amlogic.nix
index 926f1e512788..8c1c5062d34a 100644
--- a/pkgs/misc/uboot/amlogic.nix
+++ b/pkgs/misc/uboot/amlogic.nix
@@ -2,6 +2,7 @@
 , armTrustedFirmwareS905
 , armTrustedFirmwareTools
 , firmwareAmlogic
+, gxlimg
 , libfaketime
 , meson-tools
 , meson64-tools
@@ -97,6 +98,74 @@ let
     filesToInstall = [ "u-boot.bin" "README.md" ];
     extraMeta.platforms = ["aarch64-linux"];
   } // args);
+
+  # Recognizable by the use of `aml_encrypt_gxl`
+  buildUBootMesonGXL =
+    { FIPDIR, ... } @ args: buildUBoot ({
+    nativeBuildInputs = [
+      gxlimg
+    ];
+    
+    postBuild = ''
+      # Sign BL2
+      python3 $FIPDIR/acs_tool.py $FIPDIR/bl2.bin ./bl2_acs.bin $FIPDIR/acs.bin 0
+      sh $FIPDIR/blx_fix.sh \
+        ./bl2_acs.bin \
+        ./tmp.zero \
+        ./tmp.bl2.zero.bin \
+        $FIPDIR/bl21.bin \
+        ./tmp.bl21.zero.bin \
+        ./bl2_new.bin \
+        bl2
+      gxlimg -t bl2 -s bl2_new.bin bl2.bin.enc
+
+      # Sign Bl3*
+      sh $FIPDIR/blx_fix.sh \
+        $FIPDIR/bl30.bin \
+        ./tmp.zero \
+        ./tmp.bl30.zero.bin \
+        $FIPDIR/bl301.bin \
+        ./tmp.bl301.zero.bin \
+        ./bl30_new.bin \
+        bl30
+      gxlimg -t bl3x -c bl30_new.bin     bl30.bin.enc
+      gxlimg -t bl3x -c $FIPDIR/bl31.img bl31.img.enc
+
+      # Encrypt U-Boot
+      gxlimg -t bl3x -c u-boot.bin u-boot.bin.enc
+      gxlimg -t fip \
+        --bl2 ./bl2.bin.enc \
+        --bl30 ./bl30.bin.enc \
+        --bl31 ./bl31.img.enc \
+        --bl33 ./u-boot.bin.enc \
+        ./gxl-boot.bin
+      mv -v gxl-boot.bin u-boot.bin
+
+      # Prepare USB boot files
+      dd if=u-boot.bin of=u-boot.bin.usb.bl2 bs=49152 count=1
+      dd if=u-boot.bin of=u-boot.bin.usb.tpl skip=49152 bs=1
+
+      # Help out the user a little.
+      cat > README.md <<EOF
+      This firmware can be installed to the SPI Flash if your board has one.
+      Installing to the SPI Flash is preferred.
+
+      Alternatively, the boot firmware can be installed in the "unused" space
+      after the MBR of either the SD card or the eMMC.
+
+          $ dd if=u-boot.bin of=... conv=fsync,notrunc bs=512 seek=1
+
+      * * *
+
+      The `u-boot.bin.usb.*` files are meant to be booted through USB.
+      Look at [pyamlboot](https://github.com/superna9999/pyamlboot) for more
+      information. End-users generally don't need to care about these files.
+      EOF
+    '';
+
+    filesToInstall = [ "u-boot.bin" "u-boot.bin.usb.bl2" "u-boot.bin.usb.tpl" "README.md" ];
+    extraMeta.platforms = ["aarch64-linux"];
+  } // args);
 in
 {
   inherit buildUBootMesonG12A;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 62466fd33205..7c774b19a109 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20747,6 +20747,7 @@ in
   # Upstream U-Boot, for Amlogic
   inherit (callPackage ../misc/uboot/amlogic.nix {})
     buildUBootMesonG12A
+    buildUBootMesonGXL
     ubootOdroidC2
     ubootOdroidC4
   ;
