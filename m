From: "Colin L Rice" <colin@daedrum.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boot.loader.raspberryPi: Add configurationLimit.
Date: Sat, 20 Feb 2021 22:24:17 +0000
Message-ID: <113838.patch.1b327ca9ca49@nixpkgs.nixlore.dev>
In-Reply-To: <113838@nixpkgs.nixlore.dev>
References: <113838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113838/commits/1b327ca9ca49700d9eb20c6c4022aa4f3bd38295
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most raspberry pis (mine included), have a fixed size boot partition.
This partition will fill up if too many system generations exist. By
adding a option to set a limit, this can be mitigated by only allowing a
fixed number of generations to be copied.
---
 .../boot/loader/raspberrypi/raspberrypi-builder.sh    |  9 ++++++---
 .../system/boot/loader/raspberrypi/raspberrypi.nix    | 11 ++++++++++-
 2 files changed, 16 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/system/boot/loader/raspberrypi/raspberrypi-builder.sh b/nixos/modules/system/boot/loader/raspberrypi/raspberrypi-builder.sh
index 0541ca1ba622..0bee08930cfe 100644
--- a/nixos/modules/system/boot/loader/raspberrypi/raspberrypi-builder.sh
+++ b/nixos/modules/system/boot/loader/raspberrypi/raspberrypi-builder.sh
@@ -9,17 +9,19 @@ export PATH=/empty
 for i in @path@; do PATH=$PATH:$i/bin; done
 
 usage() {
-    echo "usage: $0 -c <path-to-default-configuration> [-d <boot-dir>]" >&2
+    echo "usage: $0 -c <path-to-default-configuration> [-d <boot-dir>] [-g <num-generations>]" >&2
     exit 1
 }
 
 default=                # Default configuration
 target=/boot            # Target directory
+numGenerations=0        # Number of other generations to include in the menu
 
-while getopts "c:d:" opt; do
+while getopts "c:d:g:" opt; do
     case "$opt" in
         c) default="$OPTARG" ;;
         d) target="$OPTARG" ;;
+        g) numGenerations="$OPTARG" ;;
         \?) usage ;;
     esac
 done
@@ -107,7 +109,8 @@ addEntry $default default
 for generation in $(
     (cd /nix/var/nix/profiles && ls -d system-*-link) \
     | sed 's/system-\([0-9]\+\)-link/\1/' \
-    | sort -n -r); do
+    | sort -n -r \
+    | head -n $numGenerations); do
     link=/nix/var/nix/profiles/system-$generation-link
     addEntry $link $generation
 done
diff --git a/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix b/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix
index 1023361f0b1f..baa2d2e38cc0 100644
--- a/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix
+++ b/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix
@@ -12,7 +12,7 @@ let
     if cfg.uboot.enable then
       "${builderUboot} -g ${toString cfg.uboot.configurationLimit} -t ${timeoutStr} -c"
     else
-      "${builderGeneric} -c";
+      "${builderGeneric} -c -g ${toString cfg.configurationLimit}";
 
   blCfg = config.boot.loader;
   timeoutStr = if blCfg.timeout == null then "-1" else toString blCfg.timeout;
@@ -61,6 +61,15 @@ in
         description = "";
       };
 
+      configurationLimit = mkOption {
+        default = 20;
+        example = 10;
+        type = types.int;
+        description = ''
+          Maximum number of generations to copy to the boot disk.
+        '';
+      };
+
       uboot = {
         enable = mkOption {
           default = false;
