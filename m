From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos boot rpi: add rpi4uefi+grub as rpi4 bootldr
Date: Wed, 10 Feb 2021 21:10:41 +0000
Message-ID: <112681.patch.7226a9d4af32@nixpkgs.nixlore.dev>
In-Reply-To: <112681@nixpkgs.nixlore.dev>
References: <112681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112681/commits/7226a9d4af329b2a027ce9094dc687e66f426a7c
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../boot/loader/raspberrypi/raspberrypi.nix   | 26 ++++++++++-
 .../loader/raspberrypi/rpi4uefi-builder.nix   | 44 +++++++++++++++++++
 .../loader/raspberrypi/rpi4uefi-builder.sh    | 31 +++++++++++++
 3 files changed, 99 insertions(+), 2 deletions(-)
 create mode 100644 nixos/modules/system/boot/loader/raspberrypi/rpi4uefi-builder.nix
 create mode 100644 nixos/modules/system/boot/loader/raspberrypi/rpi4uefi-builder.sh

diff --git a/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix b/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix
index 1023361f0b1f..a67d791316a1 100644
--- a/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix
+++ b/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix
@@ -7,10 +7,13 @@ let
 
   builderUboot = import ./uboot-builder.nix { inherit pkgs configTxt; inherit (cfg) version; };
   builderGeneric = import ./raspberrypi-builder.nix { inherit pkgs configTxt; };
+  builderRpi4uefi = import ./rpi4uefi-builder.nix { inherit pkgs config lib; };
 
   builder =
     if cfg.uboot.enable then
       "${builderUboot} -g ${toString cfg.uboot.configurationLimit} -t ${timeoutStr} -c"
+    else if cfg.rpi4uefi.enable then
+      "${builderRpi4uefi} -t ${timeoutStr} -c"
     else
       "${builderGeneric} -c";
 
@@ -61,6 +64,16 @@ in
         description = "";
       };
 
+      rpi4uefi = {
+        enable = mkOption {
+          default = false;
+          type = types.bool;
+          description = ''
+            Enable using rpi4uefi as bootmanager for the raspberry pi.
+          '';
+        };
+      };
+
       uboot = {
         enable = mkOption {
           default = false;
@@ -93,10 +106,19 @@ in
   };
 
   config = mkIf cfg.enable {
-    assertions = singleton {
+    assertions = [
+    {
       assertion = !pkgs.stdenv.hostPlatform.isAarch64 || cfg.version >= 3;
       message = "Only Raspberry Pi >= 3 supports aarch64.";
-    };
+    }
+    {
+      assertion = !cfg.rpi4uefi.enable || cfg.version >= 4;
+      message = "Only Raspberry Pi >= 4 supports rpi4uefi.";
+    }
+    # TODO: we don't assert between the sub-bootloader
+    # right-now it's either rpi or uboot, if uboot=true
+    # now we have additional invariants so we need to change api and/or assertions
+  ];
 
     system.build.installBootLoader = builder;
     system.boot.loader.id = "raspberrypi";
diff --git a/nixos/modules/system/boot/loader/raspberrypi/rpi4uefi-builder.nix b/nixos/modules/system/boot/loader/raspberrypi/rpi4uefi-builder.nix
new file mode 100644
index 000000000000..a481a985538d
--- /dev/null
+++ b/nixos/modules/system/boot/loader/raspberrypi/rpi4uefi-builder.nix
@@ -0,0 +1,44 @@
+{ pkgs, config, lib }:
+
+let
+  # TODO: allow user to extend this maybe?
+  # but for now we use the config.txt directly from the rpi4_uefi release
+  configTxt = ''
+  '';
+
+  grubBootBuilder =
+    (import ../systemd-boot/gummiboot-builder.nix {
+      pkgs = pkgs.buildPackages;
+      inherit config lib;
+    });
+
+  rpi4uefi = pkgs.callPackage (
+    { stdenv, runCommandNoCC, unzip }:
+    let
+      version = "v1.22";
+      sha256 = "0yklg00fmg82rg1plyz6wc3kdgss9xp85ilhmc61p6jgvn0s138q";
+      src = builtins.fetchurl {
+        url = "https://github.com/pftf/RPi4/releases/download/${version}/RPi4_UEFI_Firmware_${version}.zip";
+        inherit sha256;
+      };
+    in
+      runCommandNoCC "rpi4-uefi-fw-${version}" {} ''
+        mkdir -p $out/
+        echo ${unzip}/bin/unzip "${src}" -d $out/
+        ${unzip}/bin/unzip "${src}" -d $out/
+      ''
+  ) {};
+
+  nextStage = grubBootBuilder;
+in
+pkgs.substituteAll {
+  src = ./rpi4uefi-builder.sh;
+  isExecutable = true;
+  inherit (pkgs) bash;
+  path = [pkgs.coreutils pkgs.gnused pkgs.gnugrep];
+  rpi4uefi = rpi4-uefi;
+  systemdBootBuilder = "${systemdBootBuilder}";
+  grubBootBuilder = "${grubBootBuilder}";
+  efiSysMountPoint = config.boot.loader.efi.efiSysMountPoint;
+  inherit configTxt;
+}
diff --git a/nixos/modules/system/boot/loader/raspberrypi/rpi4uefi-builder.sh b/nixos/modules/system/boot/loader/raspberrypi/rpi4uefi-builder.sh
new file mode 100644
index 000000000000..5887cd69a85f
--- /dev/null
+++ b/nixos/modules/system/boot/loader/raspberrypi/rpi4uefi-builder.sh
@@ -0,0 +1,31 @@
+#! @bash@/bin/sh -e
+
+target=@efiSysMountPoint@ # Target directory
+config=""
+
+while getopts "t:c:d:g:" opt; do
+    case "$opt" in
+        d) target="$OPTARG" ;;
+        c) config="$OPTARG" ;;
+        *) ;;
+    esac
+done
+
+copyForced() {
+    local src="$1"
+    local dst="$2"
+    cp $src $dst.tmp
+    mv $dst.tmp $dst
+}
+
+"@grubBootBuilder@" "${config}"
+
+# Add the firmware files
+rpi4uefidir=@rpi4uefi@
+copyForced $rpi4uefidir/start4.elf $target/start4.elf
+copyForced $rpi4uefidir/fixup4.dat $target/fixup4.dat
+copyForced $rpi4uefidir/RPI_EFI.fd $target/RPI_EFI.fd
+copyForced $rpi4uefidir/config.txt $target/config.txt
+copyForced $rpi4uefidir/bcm2711-rpi-4-b.dtb $target/bcm2711-rpi-4-b.dtb
+copyForced $rpi4uefidir/bcm2711-rpi-400.dtb $target/bcm2711-rpi-400.dtb
+copyForced $rpi4uefidir/bcm2711-rpi-cm4.dtb $target/bcm2711-rpi-cm4.dtb
