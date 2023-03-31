From: "Ali Caglayan" <alizter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] coq: add support for -native-compiler yes
Date: Fri, 31 Mar 2023 18:34:58 +0000
Message-ID: <224110.patch.555faa05d4ac@nixpkgs.nixlore.dev>
In-Reply-To: <224110@nixpkgs.nixlore.dev>
References: <224110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224110/commits/555faa05d4ac57b9250a40f3ca8b2a71a239db5a
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ali Caglayan <alizter@gmail.com>
---
 doc/languages-frameworks/coq.section.md       |  5 ++
 .../science/logic/coq/default.nix             |  9 ++-
 pkgs/top-level/all-packages.nix               | 28 +++----
 pkgs/top-level/coq-packages.nix               | 73 +++++++++++++------
 4 files changed, 78 insertions(+), 37 deletions(-)

diff --git a/doc/languages-frameworks/coq.section.md b/doc/languages-frameworks/coq.section.md
index e359acb3a809..62627df9de00 100644
--- a/doc/languages-frameworks/coq.section.md
+++ b/doc/languages-frameworks/coq.section.md
@@ -7,6 +7,7 @@ The Coq derivation is overridable through the `coq.override overrides`, where ov
 * `version` (optional, defaults to the latest version of Coq selected for nixpkgs, see `pkgs/top-level/coq-packages` to witness this choice), which follows the conventions explained in the `coqPackages` section below,
 * `customOCamlPackages` (optional, defaults to `null`, which lets Coq choose a version automatically), which can be set to any of the ocaml packages attribute of `ocaml-ng` (such as `ocaml-ng.ocamlPackages_4_10` which is the default for Coq 8.11 for example).
 * `coq-version` (optional, defaults to the short version e.g. "8.10"), is a version number of the form "x.y" that indicates which Coq's version build behavior to mimic when using a source which is not a release. E.g. `coq.override { version = "d370a9d1328a4e1cdb9d02ee032f605a9d94ec7a"; coq-version = "8.10"; }`.
+* `native-compiler` (optional, defaults to `false`), enables or disables compilation of Coq files to natively executable code. Coq with this enabled is available through the `coq_native` package.
 
 The associated package set can be obtained using `mkCoqPackages coq`, where `coq` is the derivation to use.
 
@@ -89,6 +90,10 @@ with lib; mkCoqDerivation {
 }
 ```
 
+## Native compilation {#coq-native-compilation}
+
+Variants of the `coq` and `coqPackages` derivations, for each version of Coq, with `native-compilation` enabled are available. These are called `coq_native` and `coq_nativePackages` respectively.
+
 ## Three ways of overriding Coq packages {#coq-overriding-packages}
 
 There are three distinct ways of changing a Coq package by overriding one of its values: `.override`, `overrideCoqDerivation`, and `.overrideAttrs`.  This section explains what sort of values can be overridden with each of these methods.
diff --git a/pkgs/applications/science/logic/coq/default.nix b/pkgs/applications/science/logic/coq/default.nix
index 81fab07ecbf8..c58f13285606 100644
--- a/pkgs/applications/science/logic/coq/default.nix
+++ b/pkgs/applications/science/logic/coq/default.nix
@@ -10,6 +10,7 @@
 , ocamlPackages_4_05, ocamlPackages_4_09, ocamlPackages_4_10, ocamlPackages_4_12
 , ocamlPackages_4_14
 , ncurses
+, native-compiler ? false # Whether to build with -native-compiler yes
 , buildIde ? null # default is true for Coq < 8.14 and false for Coq >= 8.14
 , glib, gnome, wrapGAppsHook, makeDesktopItem, copyDesktopItems
 , csdp ? null
@@ -66,6 +67,7 @@ let
   buildIde = args.buildIde or (!coqAtLeast "8.14");
   ideFlags = optionalString (buildIde && !coqAtLeast "8.10")
     "-lablgtkdir ${ocamlPackages.lablgtk}/lib/ocaml/*/site-lib/lablgtk2 -coqide opt";
+  nativeFlags = optionalString native-compiler "-native-compiler yes";
   csdpPatch = lib.optionalString (csdp != null) ''
     substituteInPlace plugins/micromega/sos.ml --replace "; csdp" "; ${csdp}/bin/csdp"
     substituteInPlace plugins/micromega/coq_micromega.ml --replace "System.is_in_system_path \"csdp\"" "true"
@@ -81,6 +83,7 @@ let
   ocamlNativeBuildInputs = with ocamlPackages; [ ocaml findlib ]
     ++ optional (coqAtLeast "8.14") dune_2;
   ocamlPropagatedBuildInputs = [ ]
+    ++ optional native-compiler [ ocamlPackages.ocaml ]
     ++ optional (!coqAtLeast "8.10") ocamlPackages.camlp5
     ++ optional (!coqAtLeast "8.13") ocamlPackages.num
     ++ optional (coqAtLeast "8.13") ocamlPackages.zarith;
@@ -174,9 +177,13 @@ self = stdenv.mkDerivation {
 
   preConfigure = if coqAtLeast "8.10" then ''
     patchShebangs dev/tools/
+    configureFlagsArray=(
+      ${nativeFlags}
+    )
   '' else ''
     configureFlagsArray=(
       ${ideFlags}
+      ${nativeFlags}
     )
   '';
 
@@ -218,7 +225,7 @@ self = stdenv.mkDerivation {
     homepage = "http://coq.inria.fr";
     license = licenses.lgpl21;
     branch = coq-version;
-    maintainers = with maintainers; [ roconnor thoughtpolice vbgl Zimmi48 ];
+    maintainers = with maintainers; [ alizter roconnor thoughtpolice vbgl Zimmi48 ];
     platforms = platforms.unix;
     mainProgram = "coqide";
   };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3dc630ec5c33..ef6082be6b37 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37493,20 +37493,20 @@ with pkgs;
       ocamlPackages_4_14
     ;
   }) mkCoqPackages
-    coqPackages_8_5  coq_8_5
-    coqPackages_8_6  coq_8_6
-    coqPackages_8_7  coq_8_7
-    coqPackages_8_8  coq_8_8
-    coqPackages_8_9  coq_8_9
-    coqPackages_8_10 coq_8_10
-    coqPackages_8_11 coq_8_11
-    coqPackages_8_12 coq_8_12
-    coqPackages_8_13 coq_8_13
-    coqPackages_8_14 coq_8_14
-    coqPackages_8_15 coq_8_15
-    coqPackages_8_16 coq_8_16
-    coqPackages_8_17 coq_8_17
-    coqPackages      coq
+    coqPackages_8_5  coq_8_5  coq_nativePackages_8_5  coq_native_8_5
+    coqPackages_8_6  coq_8_6  coq_nativePackages_8_6  coq_native_8_6
+    coqPackages_8_7  coq_8_7  coq_nativePackages_8_7  coq_native_8_7
+    coqPackages_8_8  coq_8_8  coq_nativePackages_8_8  coq_native_8_8
+    coqPackages_8_9  coq_8_9  coq_nativePackages_8_9  coq_native_8_9
+    coqPackages_8_10 coq_8_10 coq_nativePackages_8_10 coq_native_8_10
+    coqPackages_8_11 coq_8_11 coq_nativePackages_8_11 coq_native_8_11
+    coqPackages_8_12 coq_8_12 coq_nativePackages_8_12 coq_native_8_12
+    coqPackages_8_13 coq_8_13 coq_nativePackages_8_13 coq_native_8_13
+    coqPackages_8_14 coq_8_14 coq_nativePackages_8_14 coq_native_8_14
+    coqPackages_8_15 coq_8_15 coq_nativePackages_8_15 coq_native_8_15
+    coqPackages_8_16 coq_8_16 coq_nativePackages_8_16 coq_native_8_16
+    coqPackages_8_17 coq_8_17 coq_nativePackages_8_17 coq_native_8_17
+    coqPackages      coq      coq_nativePackages      coq_native
   ;
 
   coq2html = callPackage ../tools/typesetting/coq2html { };
diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
index ca25f9beef52..e1c7ce8cc9bd 100644
--- a/pkgs/top-level/coq-packages.nix
+++ b/pkgs/top-level/coq-packages.nix
@@ -133,14 +133,13 @@ let
               else v))
       ) (lib.attrNames set)
     );
-  mkCoq = version: callPackage ../applications/science/logic/coq {
-    inherit version
+  mkCoq = {version, native-compiler ? false}: callPackage ../applications/science/logic/coq {
+    inherit version native-compiler
       ocamlPackages_4_05
       ocamlPackages_4_09
       ocamlPackages_4_10
       ocamlPackages_4_12
-      ocamlPackages_4_14
-    ;
+      ocamlPackages_4_14;
   };
 in rec {
 
@@ -156,25 +155,25 @@ in rec {
     let self = lib.makeScope newScope (lib.flip mkCoqPackages' coq); in
     self.filterPackages (! coq.dontFilter or false);
 
-  coq_8_5  = mkCoq "8.5";
-  coq_8_6  = mkCoq "8.6";
-  coq_8_7  = mkCoq "8.7";
-  coq_8_8  = mkCoq "8.8";
-  coq_8_9  = mkCoq "8.9";
-  coq_8_10 = mkCoq "8.10";
-  coq_8_11 = mkCoq "8.11";
-  coq_8_12 = mkCoq "8.12";
-  coq_8_13 = mkCoq "8.13";
-  coq_8_14 = mkCoq "8.14";
-  coq_8_15 = mkCoq "8.15";
-  coq_8_16 = mkCoq "8.16";
-  coq_8_17 = mkCoq "8.17";
+  coq_8_5  = mkCoq { version = "8.5"; };
+  coq_8_6  = mkCoq { version = "8.6"; };
+  coq_8_7  = mkCoq { version = "8.7"; };
+  coq_8_8  = mkCoq { version = "8.8"; };
+  coq_8_9  = mkCoq { version = "8.9"; };
+  coq_8_10 = mkCoq { version = "8.10"; };
+  coq_8_11 = mkCoq { version = "8.11"; };
+  coq_8_12 = mkCoq { version = "8.12"; };
+  coq_8_13 = mkCoq { version = "8.13"; };
+  coq_8_14 = mkCoq { version = "8.14"; };
+  coq_8_15 = mkCoq { version = "8.15"; };
+  coq_8_16 = mkCoq { version = "8.16"; };
+  coq_8_17 = mkCoq { version = "8.17"; };
 
-  coqPackages_8_5 = mkCoqPackages coq_8_5;
-  coqPackages_8_6 = mkCoqPackages coq_8_6;
-  coqPackages_8_7 = mkCoqPackages coq_8_7;
-  coqPackages_8_8 = mkCoqPackages coq_8_8;
-  coqPackages_8_9 = mkCoqPackages coq_8_9;
+  coqPackages_8_5  = mkCoqPackages coq_8_5;
+  coqPackages_8_6  = mkCoqPackages coq_8_6;
+  coqPackages_8_7  = mkCoqPackages coq_8_7;
+  coqPackages_8_8  = mkCoqPackages coq_8_8;
+  coqPackages_8_9  = mkCoqPackages coq_8_9;
   coqPackages_8_10 = mkCoqPackages coq_8_10;
   coqPackages_8_11 = mkCoqPackages coq_8_11;
   coqPackages_8_12 = mkCoqPackages coq_8_12;
@@ -186,4 +185,34 @@ in rec {
   coqPackages = recurseIntoAttrs coqPackages_8_16;
   coq = coqPackages.coq;
 
+  # Coq + native-compiler
+  coq_native_8_5  = mkCoq { version = "8.5";  native-compiler = true; };
+  coq_native_8_6  = mkCoq { version = "8.6";  native-compiler = true; };
+  coq_native_8_7  = mkCoq { version = "8.7";  native-compiler = true; };
+  coq_native_8_8  = mkCoq { version = "8.8";  native-compiler = true; };
+  coq_native_8_9  = mkCoq { version = "8.9";  native-compiler = true; };
+  coq_native_8_10 = mkCoq { version = "8.10"; native-compiler = true; };
+  coq_native_8_11 = mkCoq { version = "8.11"; native-compiler = true; };
+  coq_native_8_12 = mkCoq { version = "8.12"; native-compiler = true; };
+  coq_native_8_13 = mkCoq { version = "8.13"; native-compiler = true; };
+  coq_native_8_14 = mkCoq { version = "8.14"; native-compiler = true; };
+  coq_native_8_15 = mkCoq { version = "8.15"; native-compiler = true; };
+  coq_native_8_16 = mkCoq { version = "8.16"; native-compiler = true; };
+  coq_native_8_17 = mkCoq { version = "8.17"; native-compiler = true; };
+
+  coq_nativePackages_8_5  = mkCoqPackages coq_native_8_5;
+  coq_nativePackages_8_6  = mkCoqPackages coq_native_8_6;
+  coq_nativePackages_8_7  = mkCoqPackages coq_native_8_7;
+  coq_nativePackages_8_8  = mkCoqPackages coq_native_8_8;
+  coq_nativePackages_8_9  = mkCoqPackages coq_native_8_9;
+  coq_nativePackages_8_10 = mkCoqPackages coq_native_8_10;
+  coq_nativePackages_8_11 = mkCoqPackages coq_native_8_11;
+  coq_nativePackages_8_12 = mkCoqPackages coq_native_8_12;
+  coq_nativePackages_8_13 = mkCoqPackages coq_native_8_13;
+  coq_nativePackages_8_14 = mkCoqPackages coq_native_8_14;
+  coq_nativePackages_8_15 = mkCoqPackages coq_native_8_15;
+  coq_nativePackages_8_16 = mkCoqPackages coq_native_8_16;
+  coq_nativePackages_8_17 = mkCoqPackages coq_native_8_17;
+  coq_nativePackages = recurseIntoAttrs coq_nativePackages_8_17;
+  coq_native = coq_nativePackages.coq;
 }
