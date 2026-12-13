From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] uboot-pixel3a: init at 2026.10
Date: Sun, 13 Dec 2026 13:18:47 +0000
Message-ID: <601850.patch.dc8f0de2fd95@nixpkgs.nixlore.dev>
In-Reply-To: <601850@nixpkgs.nixlore.dev>
References: <601850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601850/commits/dc8f0de2fd9568c70adeefc9b212b6303f2194f4
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build U-Boot for the Pixel 3a (codename "sargo"). This U-Boot build
let's us boot regular systemd-boot which allows us to use NixOS on this
phone.

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/ub/uboot-pixel3a/package.nix | 61 +++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/ub/uboot-pixel3a/package.nix

diff --git a/pkgs/by-name/ub/uboot-pixel3a/package.nix b/pkgs/by-name/ub/uboot-pixel3a/package.nix
new file mode 100644
index 000000000000..470bbb67dbd7
--- /dev/null
+++ b/pkgs/by-name/ub/uboot-pixel3a/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  buildUBoot,
+  mkbootimg-osm0sis,
+}:
+let
+  dtb = "qcom/sdm670-google-sargo";
+in
+buildUBoot {
+  # scan userdata partition for subpartitions
+  prePatch = ''
+    substituteInPlace board/qualcomm/qcom-phone.env --replace-fail \
+      'preboot=scsi scan' \
+      'preboot=${
+        lib.concatStringsSep "; " [
+          "mmc rescan"
+          "part start mmc 0 userdata userdata_start"
+          "part size mmc 0 userdata userdata_size"
+          "blkmap create root"
+          "blkmap map root 0 0x\${userdata_size} linear mmc 0 0x\${userdata_start}"
+        ]
+      }'
+  '';
+
+  defconfig = lib.concatStringsSep " " [
+    "qcom_defconfig"
+    "qcom-phone.config"
+    "google-pixel.config"
+  ];
+
+  # blkmap let's us boot from subpartitions
+  extraConfig = ''
+    CONFIG_DEFAULT_DEVICE_TREE=qcom/sdm670-google-sargo
+    CONFIG_BLKMAP=y
+    CONFIG_CMD_BLKMAP=y
+  '';
+
+  preInstall = ''
+    gzip -c u-boot-nodtb.bin > u-boot-nodtb.bin.gz
+    cat u-boot-nodtb.bin.gz dts/upstream/src/arm64/${dtb}.dtb > uboot-dtb
+    ${lib.getExe mkbootimg-osm0sis} --base 0x0 --kernel_offset 0x8000 \
+      --pagesize 2048 --kernel uboot-dtb -o u-boot.img
+  '';
+
+  filesToInstall = [
+    "u-boot.img"
+  ];
+
+  extraMeta = {
+    platforms = [ "aarch64-linux" ];
+    longDescription = ''
+      Second-stage boot loader for the Google Pixel 3a (sargo).
+
+      Flashing instructions:
+      1. Reboot into the bootloader mode (Power + Volume Down)
+      2. Flash U-Boot: `fastboot flash boot u-boot.img`
+      3. Erase the dtbo partition: `fastboot erase dtbo`
+      4. Reboot: `fastboot reboot`
+    '';
+  };
+}
