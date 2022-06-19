From: "David Reiss" <dnr@dnr.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] add copyKernels and storePath options
Date: Sun, 19 Jun 2022 01:21:30 +0000
Message-ID: <178191.patch.000b272ea30a@nixpkgs.nixlore.dev>
In-Reply-To: <178191@nixpkgs.nixlore.dev>
References: <178191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178191/commits/000b272ea30a103c4ae0ac972ef33da77c49265e
X-GitHub-Login: dnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../generic-extlinux-compatible/default.nix   | 22 +++++++++++++++++--
 .../extlinux-conf-builder.nix                 |  3 ++-
 .../extlinux-conf-builder.sh                  | 11 ++++++----
 3 files changed, 29 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix b/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
index 545b594674f3..231d2e77ba5e 100644
--- a/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
+++ b/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
@@ -10,9 +10,9 @@ let
   timeoutStr = if blCfg.timeout == null then "-1" else toString blCfg.timeout;
 
   # The builder used to write during system activation
-  builder = import ./extlinux-conf-builder.nix { inherit pkgs; };
+  builder = import ./extlinux-conf-builder.nix { inherit pkgs cfg; };
   # The builder exposed in populateCmd, which runs on the build architecture
-  populateBuilder = import ./extlinux-conf-builder.nix { pkgs = pkgs.buildPackages; };
+  populateBuilder = import ./extlinux-conf-builder.nix { pkgs = pkgs.buildPackages; inherit cfg; };
 in
 {
   options = {
@@ -65,6 +65,24 @@ in
         '';
       };
 
+      copyKernels = mkOption {
+        default = false;
+        type = types.bool;
+        description = ''
+          Whether to copy the necessary boot files into /boot, so
+          /nix/store is not needed by the boot loader. This is done
+          automatically if /boot is on a different partition than /.
+        '';
+      };
+
+      storePath = mkOption {
+        default = "/nix/store";
+        type = types.str;
+        description = ''
+          Path to the Nix store when looking for kernels at boot.
+          Only makes sense when copyKernels is false.
+        '';
+      };
     };
   };
 
diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.nix b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.nix
index 576a07c1d272..a4066a14666d 100644
--- a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.nix
+++ b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.nix
@@ -1,8 +1,9 @@
-{ pkgs }:
+{ pkgs, cfg }:
 
 pkgs.substituteAll {
   src = ./extlinux-conf-builder.sh;
   isExecutable = true;
   path = [pkgs.coreutils pkgs.gnused pkgs.gnugrep];
   inherit (pkgs) bash;
+  inherit (cfg) copyKernels storePath;
 }
diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
index 80b6a646af93..c458d286749a 100644
--- a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
+++ b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
@@ -1,4 +1,4 @@
-#! @bash@/bin/sh -e
+#! @bash@/bin/bash -e
 
 shopt -s nullglob
 
@@ -37,7 +37,9 @@ done
 
 [ "$timeout" = "" -o "$default" = "" ] && usage
 
-mkdir -p $target/nixos
+if [[ -n "@copyKernels@" ]]; then
+    mkdir -p $target/nixos
+fi
 mkdir -p $target/extlinux
 
 # Convert a path to a file in the Nix store such as
@@ -53,8 +55,9 @@ declare -A filesCopied
 copyToKernelsDir() {
     local src=$(readlink -f "$1")
     # Don't copy if on same filesystem, just point to the original.
-    if [[ $(stat -f -c %i $src) = $(stat -f -c %i $target/nixos) ]]; then
-        echo "$src"
+    if [[ -z "@copyKernels@" && $(stat -f -c %i $src) = $(stat -f -c %i $target/) ]]; then
+        # Replace /nix/store with storePath
+        echo "${src/#\/nix\/store/@storePath@}"
         return
     fi
     local reldst="nixos/$(cleanName $src)"
