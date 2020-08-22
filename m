From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] initrd: cross compile fix
Date: Sat, 22 Aug 2020 16:40:19 +0000
Message-ID: <96005.patch.5fd9e5faf815@nixpkgs.nixlore.dev>
In-Reply-To: <96005@nixpkgs.nixlore.dev>
References: <96005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96005/commits/5fd9e5faf815d2da17409fbd21863f01bbdfa45f
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/netboot/netboot.nix |  2 +-
 nixos/modules/system/boot/stage-1.nix       | 23 +++++++++++++++------
 pkgs/build-support/kernel/make-initrd.nix   | 11 +++++++---
 pkgs/build-support/kernel/make-initrd.sh    |  2 +-
 4 files changed, 27 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/installer/netboot/netboot.nix b/nixos/modules/installer/netboot/netboot.nix
index 95eba86bcb65..9067a821f33e 100644
--- a/nixos/modules/installer/netboot/netboot.nix
+++ b/nixos/modules/installer/netboot/netboot.nix
@@ -76,7 +76,7 @@ with lib;
 
     # Create the initrd
     system.build.netbootRamdisk = pkgs.makeInitrd {
-      inherit (config.boot.initrd) compressor;
+      inherit (config.boot.initrd) compressor compressorArgs;
       prepend = [ "${config.system.build.initialRamdisk}/initrd" ];
 
       contents =
diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index a04660fb56e7..d1a3406e1b66 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -302,12 +302,11 @@ let
     '';
   };
 
-
   # The closure of the init script of boot stage 1 is what we put in
   # the initial RAM disk.
   initialRamdisk = pkgs.makeInitrd {
     name = "initrd-${kernel-name}";
-    inherit (config.boot.initrd) compressor prepend;
+    inherit (config.boot.initrd) compressor compressorArgs prepend;
 
     contents =
       [ { object = bootStage1;
@@ -333,7 +332,10 @@ let
 
   # Script to add secret files to the initrd at bootloader update time
   initialRamdiskSecretAppender =
-    pkgs.writeScriptBin "append-initrd-secrets"
+    let compressBin = lib.getBin pkgs.${config.boot.initrd.compressor};
+        compressExe = if config.boot.initrd.compressor == "cat" then "cat"
+          else "${compressBin}/bin/${config.boot.initrd.compressor}";
+    in pkgs.writeScriptBin "append-initrd-secrets"
       ''
         #!${pkgs.bash}/bin/bash -e
         function usage {
@@ -375,7 +377,7 @@ let
          }
 
         (cd "$tmp" && find . -print0 | sort -z | cpio -o -H newc -R +0:+0 --reproducible --null) | \
-          ${config.boot.initrd.compressor} >> "$1"
+          ${compressExe} ${lib.escapeShellArgs config.boot.initrd.compressorArgs} >> "$1"
       '';
 
 in
@@ -511,12 +513,19 @@ in
 
     boot.initrd.compressor = mkOption {
       internal = true;
-      default = "gzip -9n";
-      type = types.str;
+      default = "gzip";
+      type = types.enum [ "cat" "gzip" "bzip2" "xz" "lz4" "lzop" "zstd" ];
       description = "The compressor to use on the initrd image.";
       example = "xz";
     };
 
+    boot.initrd.compressorArgs = mkOption {
+      internal = true;
+      default = [];
+      type = types.listOf types.str;
+      description = "Arguments to pass to the compressor for the initrd image.";
+    };
+
     boot.initrd.secrets = mkOption
       { default = {};
         type = types.attrsOf (types.nullOr types.path);
@@ -604,6 +613,8 @@ in
       }
     ];
 
+    boot.initrd.compressorArgs = mkIf (config.boot.initrd.compressor == "gzip") (mkDefault [ "-9n" ]);
+
     system.build =
       { inherit bootStage1 initialRamdisk initialRamdiskSecretAppender extraUtils; };
 
diff --git a/pkgs/build-support/kernel/make-initrd.nix b/pkgs/build-support/kernel/make-initrd.nix
index ed5dbdaee171..b80f5c1d2eb6 100644
--- a/pkgs/build-support/kernel/make-initrd.nix
+++ b/pkgs/build-support/kernel/make-initrd.nix
@@ -14,10 +14,13 @@
 
 { stdenvNoCC, perl, cpio, contents, ubootTools
 , name ? "initrd"
-, compressor ? "gzip -9n"
+, compressor ? "gzip"
+, compressorArgs ? []
+, buildPackages
 , prepend ? []
 , lib
 }:
+assert lib.elem compressor ["cat" "gzip" "bzip2" "xz" "lz4" "lzop" "zstd"];
 let
   # !!! Move this into a public lib function, it is probably useful for others
   toValidStoreName = x: with builtins;
@@ -31,7 +34,8 @@ in stdenvNoCC.mkDerivation rec {
   makeUInitrd = stdenvNoCC.hostPlatform.platform.kernelTarget == "uImage";
 
   nativeBuildInputs = [ perl cpio ]
-    ++ stdenvNoCC.lib.optional makeUInitrd ubootTools;
+    ++ stdenvNoCC.lib.optional makeUInitrd ubootTools
+    ++ lib.optionals (compressor != "cat") [ buildPackages.${compressor} ];
 
   # !!! should use XML.
   objects = map (x: x.object) contents;
@@ -48,5 +52,6 @@ in stdenvNoCC.mkDerivation rec {
       (lib.range 0 (lib.length contents - 1));
   pathsFromGraph = ./paths-from-graph.pl;
 
-  inherit compressor prepend;
+  compress = "${compressor} ${lib.escapeShellArgs compressorArgs}";
+  inherit prepend;
 }
diff --git a/pkgs/build-support/kernel/make-initrd.sh b/pkgs/build-support/kernel/make-initrd.sh
index 0aeaedeb3724..5788b6b20a3e 100644
--- a/pkgs/build-support/kernel/make-initrd.sh
+++ b/pkgs/build-support/kernel/make-initrd.sh
@@ -40,7 +40,7 @@ for PREP in $prepend; do
   cat $PREP >> $out/initrd
 done
 (cd root && find * -print0 | xargs -0r touch -h -d '@1')
-(cd root && find * -print0 | sort -z | cpio -o -H newc -R +0:+0 --reproducible --null | $compressor >> $out/initrd)
+(cd root && find * -print0 | sort -z | cpio -o -H newc -R +0:+0 --reproducible --null | eval -- $compress >> $out/initrd)
 
 if [ -n "$makeUInitrd" ]; then
     mv $out/initrd $out/initrd.gz
