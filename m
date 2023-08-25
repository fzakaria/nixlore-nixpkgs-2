From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] texlive.combine: add setup hook
Date: Fri, 25 Aug 2023 19:06:15 +0000
Message-ID: <251434.patch.de911f3d5e9b@nixpkgs.nixlore.dev>
In-Reply-To: <251434@nixpkgs.nixlore.dev>
References: <251434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251434/commits/de911f3d5e9b48c9af9835e47796d523e6c19f4c
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The setup hook sets the variables already used in the wrappers and
propagates their PATH dependencies.
---
 .../tools/typesetting/tex/texlive/combine.nix | 29 +++++++++++++------
 .../tools/typesetting/tex/texlive/default.nix |  4 +--
 .../typesetting/tex/texlive/env-setup-hook.sh |  7 +++++
 3 files changed, 29 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/tools/typesetting/tex/texlive/env-setup-hook.sh

diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
index 415339bf6da2b..3692d0a39bb58 100644
--- a/pkgs/tools/typesetting/tex/texlive/combine.nix
+++ b/pkgs/tools/typesetting/tex/texlive/combine.nix
@@ -1,4 +1,4 @@
-{ lib, buildEnv, runCommand, writeText, makeWrapper, libfaketime, makeFontsConf
+{ lib, buildEnv, makeSetupHook, runCommand, writeText, makeWrapper, libfaketime, makeFontsConf
 , perl, bash, coreutils, gnused, gnugrep, gawk, ghostscript
 , bin, tl, toTLPkgList }:
 # combine =
@@ -87,6 +87,12 @@ let
     ];
   };
 
+  # necessary for XeTeX to find the fonts distributed with texlive
+  fontconfigFile = makeFontsConf { fontDirectories = [ "${texmfdist}/fonts" ]; };
+
+  # very common dependencies that are not detected by tests.texlive.binaries
+  extraPropagatedBuildInputs = [ coreutils gnugrep gawk gnused ] ++ lib.optional needsGhostscript ghostscript;
+
 in (buildEnv {
 
   inherit name;
@@ -147,14 +153,9 @@ in (buildEnv {
       rm "$link"
       makeWrapper "$target" "$link" \
         --inherit-argv0 \
-        --prefix PATH : "${
-          # very common dependencies that are not detected by tests.texlive.binaries
-          lib.makeBinPath ([ coreutils gawk gnugrep gnused ] ++ lib.optional needsGhostscript ghostscript)}:$out/bin" \
+        --prefix PATH : "${lib.makeBinPath extraPropagatedBuildInputs}:$out/bin" \
         --set-default TEXMFCNF "$TEXMFCNF" \
-        --set-default FONTCONFIG_FILE "${
-          # necessary for XeTeX to find the fonts distributed with texlive
-          makeFontsConf { fontDirectories = [ "${texmfroot}/texmf-dist/fonts" ]; }
-        }"
+        --set-default FONTCONFIG_FILE "${fontconfigFile}"
       wrapCount=$((wrapCount + 1))
     done
     echo "wrapped $wrapCount binaries and scripts"
@@ -310,6 +311,16 @@ in (buildEnv {
   # link TEXMFDIST in $out/share for backward compatibility
   ''
     ln -s "$TEXMFDIST" "$out"/share/texmf
+  '' +
+  # install setup hook, record propagated build inputs, etc
+  ''
+    export texmfCnf="$TEXMFCNF"
+    export fontconfigFile="${fontconfigFile}"
+    fixupPhase
   ''
   ;
-}).overrideAttrs (_: { allowSubstitutes = true; })
+}).overrideAttrs (prev: {
+  allowSubstitutes = true;
+  propagatedBuildInputs = prev.propagatedBuildInputs or [ ] ++ extraPropagatedBuildInputs;
+  setupHook = ./env-setup-hook.sh;
+})
diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
index 979aa3ef2528d..4690014c822dd 100644
--- a/pkgs/tools/typesetting/tex/texlive/default.nix
+++ b/pkgs/tools/typesetting/tex/texlive/default.nix
@@ -2,7 +2,7 @@
   - source: ../../../../../doc/languages-frameworks/texlive.xml
   - current html: https://nixos.org/nixpkgs/manual/#sec-language-texlive
 */
-{ stdenv, lib, fetchurl, runCommand, writeText, buildEnv
+{ stdenv, lib, fetchurl, makeSetupHook, runCommand, writeText, buildEnv
 , callPackage, ghostscript_headless, harfbuzz
 , makeWrapper, installShellFiles
 , python3, ruby, perl, tk, jdk, bash, snobol4
@@ -23,7 +23,7 @@ let
 
   # function for creating a working environment from a set of TL packages
   combine = import ./combine.nix {
-    inherit bin buildEnv lib makeWrapper writeText runCommand toTLPkgList
+    inherit bin buildEnv lib makeSetupHook makeWrapper writeText runCommand toTLPkgList
       perl libfaketime makeFontsConf bash tl coreutils gawk gnugrep gnused;
     ghostscript = ghostscript_headless;
   };
diff --git a/pkgs/tools/typesetting/tex/texlive/env-setup-hook.sh b/pkgs/tools/typesetting/tex/texlive/env-setup-hook.sh
new file mode 100644
index 0000000000000..558012b891f49
--- /dev/null
+++ b/pkgs/tools/typesetting/tex/texlive/env-setup-hook.sh
@@ -0,0 +1,7 @@
+# set variables for non-wrapped binaries
+if [[ -z "${TEXMFCNF+set}" ]] ; then
+  export TEXMFCNF='@texmfCnf@'
+fi
+if [[ -z "${FONTCONFIG_FILE+set}" ]] ; then
+  export FONTCONFIG_FILE='@fontconfigFile@'
+fi
