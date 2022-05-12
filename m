From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 64/64] treewide: fix additional misspellings
Date: Thu, 12 May 2022 06:18:37 +0000
Message-ID: <172663.patch.faaef92bc281@nixpkgs.nixlore.dev>
In-Reply-To: <172663@nixpkgs.nixlore.dev>
References: <172663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172663/commits/faaef92bc2818c500f6e79c25c1defe4fb2939b7
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/development/writing-nixos-tests.section.md   | 2 +-
 .../from_md/development/writing-nixos-tests.section.xml       | 2 +-
 pkgs/development/haskell-modules/configuration-nix.nix        | 2 +-
 pkgs/development/mobile/xcodeenv/simulate-app.nix             | 2 +-
 pkgs/misc/my-env/default.nix                                  | 2 +-
 pkgs/stdenv/cross/default.nix                                 | 4 ++--
 pkgs/stdenv/cygwin/wrap-exes-to-find-dlls.sh                  | 2 +-
 pkgs/stdenv/generic/check-meta.nix                            | 4 ++--
 8 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
index e5ee1cb01ff1..78633ce3ec32 100644
--- a/nixos/doc/manual/development/writing-nixos-tests.section.md
+++ b/nixos/doc/manual/development/writing-nixos-tests.section.md
@@ -248,7 +248,7 @@ The following methods are available on machine objects:
 
 :   Wait until the supplied regular expressions match a line of the
     serial console output. This method is useful when OCR is not
-    possibile or accurate enough.
+    possible or accurate enough.
 
 `wait_for_window`
 
diff --git a/nixos/doc/manual/from_md/development/writing-nixos-tests.section.xml b/nixos/doc/manual/from_md/development/writing-nixos-tests.section.xml
index 7ce3e4cb2906..e8e5f36b1cb4 100644
--- a/nixos/doc/manual/from_md/development/writing-nixos-tests.section.xml
+++ b/nixos/doc/manual/from_md/development/writing-nixos-tests.section.xml
@@ -465,7 +465,7 @@ start_all()
           <para>
             Wait until the supplied regular expressions match a line of
             the serial console output. This method is useful when OCR is
-            not possibile or accurate enough.
+            not possible or accurate enough.
           </para>
         </listitem>
       </varlistentry>
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 4116cf51ebed..4fb9671a2116 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -666,7 +666,7 @@ self: super: builtins.intersectAttrs super {
     disableCabalFlag "build-readme" (doJailbreak super.aeson-gadt-th);
 
   neuron = overrideCabal (drv: {
-    # neuron expects the neuron-search script to be in PATH at built-time.
+    # neuron expects the neuron-search script to be in PATH at build time.
     buildTools = [ pkgs.buildPackages.makeWrapper ];
     preConfigure = ''
       mkdir -p $out/bin
diff --git a/pkgs/development/mobile/xcodeenv/simulate-app.nix b/pkgs/development/mobile/xcodeenv/simulate-app.nix
index ea0502eb9818..881a7766a1b0 100644
--- a/pkgs/development/mobile/xcodeenv/simulate-app.nix
+++ b/pkgs/development/mobile/xcodeenv/simulate-app.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation {
 
     if [ "$1" = "" ]
     then
-        # Show the user the possibile UDIDs and let him pick one, if none is provided as a command-line parameter
+        # Show the user the possible UDIDs and let them pick one, if none are provided as a command-line parameter
         xcrun simctl list
 
         echo "Please provide a UDID of a simulator:"
diff --git a/pkgs/misc/my-env/default.nix b/pkgs/misc/my-env/default.nix
index 8a35525b3e82..0572b62b7972 100644
--- a/pkgs/misc/my-env/default.nix
+++ b/pkgs/misc/my-env/default.nix
@@ -1,4 +1,4 @@
-# idea: provide a build environments for your developement of preference
+# idea: provide a build environments for your development of preference
 /*
   #### examples of use: ####
   # Add this to your ~/.config/nixpkgs/config.nix:
diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
index 32e975128fde..97f2487b7467 100644
--- a/pkgs/stdenv/cross/default.nix
+++ b/pkgs/stdenv/cross/default.nix
@@ -17,7 +17,7 @@ in lib.init bootStages ++ [
 
   # Regular native packages
   (somePrevStage: lib.last bootStages somePrevStage // {
-    # It's OK to change the built-time dependencies
+    # It's OK to change the build-time dependencies
     allowCustomOverrides = true;
   })
 
@@ -30,7 +30,7 @@ in lib.init bootStages ++ [
       assert vanillaPackages.stdenv.hostPlatform == localSystem;
       assert vanillaPackages.stdenv.targetPlatform == localSystem;
       vanillaPackages.stdenv.override { targetPlatform = crossSystem; };
-    # It's OK to change the built-time dependencies
+    # It's OK to change the build-time dependencies
     allowCustomOverrides = true;
   })
 
diff --git a/pkgs/stdenv/cygwin/wrap-exes-to-find-dlls.sh b/pkgs/stdenv/cygwin/wrap-exes-to-find-dlls.sh
index d0da8c1b65c2..239f3bb171ed 100644
--- a/pkgs/stdenv/cygwin/wrap-exes-to-find-dlls.sh
+++ b/pkgs/stdenv/cygwin/wrap-exes-to-find-dlls.sh
@@ -19,7 +19,7 @@ _cygwinWrapExesToFindDlls() {
             _TARGET="${TARGET}.exe"
         fi
 
-        # check if sould create complementary link
+        # check if we should create complementary link
         DOLINK=1
         if [[ ${_TARGET} == *.exe ]]; then
             # the canonical target has to be a .exe
diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index c0add73ba7df..20c3b446ea01 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -61,7 +61,7 @@ let
 
   isMarkedInsecure = attrs: (attrs.meta.knownVulnerabilities or []) != [];
 
-  # Alow granular checks to allow only some unfree packages
+  # Allow granular checks to allow only some unfree packages
   # Example:
   # {pkgs, ...}:
   # {
@@ -188,7 +188,7 @@ let
 
       however ${getName attrs} only has the outputs: ${builtins.concatStringsSep ", " actualOutputs}
 
-      and is missing the following ouputs:
+      and is missing the following outputs:
 
       ${lib.concatStrings (builtins.map (output: "  - ${output}\n") missingOutputs)}
     '';
