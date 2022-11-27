From: "Madoura" <madouura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] miopengemm: build documentation by default
Date: Sun, 27 Nov 2022 17:20:33 +0000
Message-ID: <203301.patch.cb9a0690cbe5@nixpkgs.nixlore.dev>
In-Reply-To: <203301@nixpkgs.nixlore.dev>
References: <203301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203301/commits/cb9a0690cbe572d77691bd55ea83584b0e98d057
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/miopengemm/default.nix          | 40 +++++++------------
 1 file changed, 15 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/libraries/miopengemm/default.nix b/pkgs/development/libraries/miopengemm/default.nix
index 0b476654ba5c..10c526cfdd6a 100644
--- a/pkgs/development/libraries/miopengemm/default.nix
+++ b/pkgs/development/libraries/miopengemm/default.nix
@@ -6,24 +6,19 @@
 , rocm-cmake
 , rocm-opencl-runtime
 , clang
-, texlive ? null
-, doxygen ? null
-, sphinx ? null
-, python3Packages ? null
+, texlive
+, doxygen
+, sphinx
+, python3Packages
 , openblas ? null
-, buildDocs ? false
 , buildTests ? false
 , buildBenchmarks ? false
 }:
 
-assert buildDocs -> texlive != null;
-assert buildDocs -> doxygen != null;
-assert buildDocs -> sphinx != null;
-assert buildDocs -> python3Packages != null;
 assert buildTests -> openblas != null;
 
 let
-  latex = lib.optionalAttrs buildDocs (texlive.combine {
+  latex = (texlive.combine {
     inherit (texlive) scheme-small
     latexmk
     tex-gyre
@@ -43,8 +38,7 @@ in stdenv.mkDerivation (finalAttrs: {
 
   outputs = [
     "out"
-  ] ++ lib.optionals buildDocs [
-    "docs"
+    "doc"
   ] ++ lib.optionals buildTests [
     "test"
   ] ++ lib.optionals buildBenchmarks [
@@ -62,16 +56,15 @@ in stdenv.mkDerivation (finalAttrs: {
     cmake
     rocm-cmake
     clang
-  ];
-
-  buildInputs = [
-    rocm-opencl-runtime
-  ] ++ lib.optionals buildDocs [
     latex
     doxygen
     sphinx
     python3Packages.sphinx_rtd_theme
     python3Packages.breathe
+  ];
+
+  buildInputs = [
+    rocm-opencl-runtime
   ] ++ lib.optionals buildTests [
     openblas
   ];
@@ -95,7 +88,7 @@ in stdenv.mkDerivation (finalAttrs: {
   ];
 
   # Unfortunately, it seems like we have to call make on these manually
-  postBuild = lib.optionalString buildDocs ''
+  postBuild = ''
     export HOME=$(mktemp -d)
     make doc
   '' + lib.optionalString buildTests ''
@@ -104,7 +97,10 @@ in stdenv.mkDerivation (finalAttrs: {
     make examples
   '';
 
-  postInstall = lib.optionalString buildTests ''
+  postInstall = ''
+    mv ../doc/html $out/share/doc/miopengemm
+    mv ../doc/pdf/miopengemm.pdf $out/share/doc/miopengemm
+  '' + lib.optionalString buildTests ''
     mkdir -p $test/bin
     find tests -executable -type f -exec mv {} $test/bin \;
     patchelf --set-rpath ${lib.makeLibraryPath finalAttrs.buildInputs}:$out/lib $test/bin/*
@@ -114,12 +110,6 @@ in stdenv.mkDerivation (finalAttrs: {
     patchelf --set-rpath ${lib.makeLibraryPath finalAttrs.buildInputs}:$out/lib $benchmark/bin/*
   '';
 
-  postFixup = lib.optionalString buildDocs ''
-    mkdir -p $docs/share/doc/miopengemm
-    mv ../doc/html $docs/share/doc/miopengemm
-    mv ../doc/pdf/miopengemm.pdf $docs/share/doc/miopengemm
-  '';
-
   passthru.updateScript = writeScript "update.sh" ''
     #!/usr/bin/env nix-shell
     #!nix-shell -i bash -p curl jq common-updater-scripts
