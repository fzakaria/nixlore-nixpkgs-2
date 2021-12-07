From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kernel: Pass all arguments with callPackage, fixes .override
Date: Tue, 07 Dec 2021 20:51:46 +0000
Message-ID: <149455.patch.d47b1cc1b27b@nixpkgs.nixlore.dev>
In-Reply-To: <149455@nixpkgs.nixlore.dev>
References: <149455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149455/commits/d47b1cc1b27bd589a35fb82e2098c3950bcba6b2
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

.override previously didn't exist on kernels because the result from
`callPackage` (which contains a `.override`) was a function which was
then called with some more arguments.

This commit fixes this by passing all arguments in one go via callPackage
---
 pkgs/os-specific/linux/kernel/generic.nix     |  3 +-
 .../linux/kernel/manual-config.nix            | 57 +++++++++----------
 2 files changed, 29 insertions(+), 31 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 48e231475d85..8f5a79a87917 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -192,7 +192,8 @@ let
     };
   }; # end of configfile derivation
 
-  kernel = (callPackage ./manual-config.nix { inherit buildPackages;  }) (basicArgs // {
+  kernel = callPackage ./manual-config.nix (basicArgs // {
+    inherit buildPackages;
     inherit modDirVersion kernelPatches randstructSeed lib stdenv extraMakeFlags extraMeta configfile;
     pos = builtins.unsafeGetAttrPos "version" args;
 
diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 4f12337c893f..902804a0aa9c 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -1,54 +1,51 @@
 { lib, buildPackages, runCommand, nettools, bc, bison, flex, perl, rsync, gmp, libmpc, mpfr, openssl
 , libelf, cpio, elfutils, zstd, gawk, python3Minimal, zlib, pahole
 , writeTextFile
-}:
-
-let
-  readConfig = configfile: import (runCommand "config.nix" {} ''
-    echo "{" > "$out"
-    while IFS='=' read key val; do
-      [ "x''${key#CONFIG_}" != "x$key" ] || continue
-      no_firstquote="''${val#\"}";
-      echo '  "'"$key"'" = "'"''${no_firstquote%\"}"'";' >> "$out"
-    done < "${configfile}"
-    echo "}" >> $out
-  '').outPath;
-in {
-  lib,
   # Allow overriding stdenv on each buildLinux call
-  stdenv,
+, stdenv
   # The kernel version
-  version,
+, version
   # Position of the Linux build expression
-  pos ? null,
+, pos ? null
   # Additional kernel make flags
-  extraMakeFlags ? [],
+, extraMakeFlags ? []
   # The version of the kernel module directory
-  modDirVersion ? version,
+, modDirVersion ? version
   # The kernel source (tarball, git checkout, etc.)
-  src,
+, src
   # a list of { name=..., patch=..., extraConfig=...} patches
-  kernelPatches ? [],
+, kernelPatches ? []
   # The kernel .config file
-  configfile,
+, configfile
   # Manually specified nixexpr representing the config
   # If unspecified, this will be autodetected from the .config
-  config ? lib.optionalAttrs allowImportFromDerivation (readConfig configfile),
+, config ?
+    let
+      readConfig = configfile: import (runCommand "config.nix" {} ''
+        echo "{" > "$out"
+        while IFS='=' read key val; do
+          [ "x''${key#CONFIG_}" != "x$key" ] || continue
+          no_firstquote="''${val#\"}";
+          echo '  "'"$key"'" = "'"''${no_firstquote%\"}"'";' >> "$out"
+        done < "${configfile}"
+        echo "}" >> $out
+      '').outPath;
+    in lib.optionalAttrs allowImportFromDerivation (readConfig configfile)
   # Custom seed used for CONFIG_GCC_PLUGIN_RANDSTRUCT if enabled. This is
   # automatically extended with extra per-version and per-config values.
-  randstructSeed ? "",
+, randstructSeed ? ""
   # Use defaultMeta // extraMeta
-  extraMeta ? {},
+, extraMeta ? {}
 
   # for module compatibility
-  isZen      ? false,
-  isLibre    ? false,
-  isHardened ? false,
+, isZen      ? false
+, isLibre    ? false
+, isHardened ? false
 
   # Whether to utilize the controversial import-from-derivation feature to parse the config
-  allowImportFromDerivation ? false,
+, allowImportFromDerivation ? false
   # ignored
-  features ? null,
+, features ? null
 }:
 
 let
