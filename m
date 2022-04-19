From: "Jos van Bakel" <jos@codeaddict.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/uboot-builder: allow setting specific dtb
Date: Tue, 19 Apr 2022 08:55:37 +0000
Message-ID: <169297.patch.84157d75b64c@nixpkgs.nixlore.dev>
In-Reply-To: <169297@nixpkgs.nixlore.dev>
References: <169297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169297/commits/84157d75b64c3f55c18c58b08904449d2c823597
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../generic-extlinux-compatible/extlinux-conf-builder.sh     | 0
 nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix | 5 ++++-
 .../modules/system/boot/loader/raspberrypi/uboot-builder.sh  | 2 +-
 3 files changed, 5 insertions(+), 2 deletions(-)
 mode change 100644 => 100755 nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
 mode change 100644 => 100755 nixos/modules/system/boot/loader/raspberrypi/uboot-builder.sh

diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
old mode 100644
new mode 100755
diff --git a/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix b/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix
index 1023361f0b1f..fde184cd92f7 100644
--- a/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix
+++ b/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix
@@ -4,13 +4,16 @@ with lib;
 
 let
   cfg = config.boot.loader.raspberryPi;
+  dtCfg = config.hardware.deviceTree;
 
   builderUboot = import ./uboot-builder.nix { inherit pkgs configTxt; inherit (cfg) version; };
   builderGeneric = import ./raspberrypi-builder.nix { inherit pkgs configTxt; };
 
   builder =
     if cfg.uboot.enable then
-      "${builderUboot} -g ${toString cfg.uboot.configurationLimit} -t ${timeoutStr} -c"
+      "${builderUboot} -g ${toString cfg.uboot.configurationLimit} -t ${timeoutStr}"
+        + lib.optionalString (dtCfg.name != null) " -n ${dtCfg.name}"
+        + " -c"
     else
       "${builderGeneric} -c";
 
diff --git a/nixos/modules/system/boot/loader/raspberrypi/uboot-builder.sh b/nixos/modules/system/boot/loader/raspberrypi/uboot-builder.sh
old mode 100644
new mode 100755
index ea591427179f..26e61e3e2553
--- a/nixos/modules/system/boot/loader/raspberrypi/uboot-builder.sh
+++ b/nixos/modules/system/boot/loader/raspberrypi/uboot-builder.sh
@@ -2,7 +2,7 @@
 
 target=/boot # Target directory
 
-while getopts "t:c:d:g:" opt; do
+while getopts "t:c:d:g:n:" opt; do
     case "$opt" in
         d) target="$OPTARG" ;;
         *) ;;
