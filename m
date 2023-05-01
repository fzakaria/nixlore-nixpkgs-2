From: "Dan Callaghan" <djc@djc.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] skia: install skia.h
Date: Mon, 01 May 2023 12:42:39 +0000
Message-ID: <229279.patch.392a2adfe981@nixpkgs.nixlore.dev>
In-Reply-To: <229279@nixpkgs.nixlore.dev>
References: <229279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229279/commits/392a2adfe981ec7422eced1617d9441972f66943
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also install a bunch of other headers which are outside include/
directories but are referenced transitively by skia.h. Seems like
skia upstream does not keep their headers very well organised.
---
 pkgs/development/libraries/skia/generic.nix | 22 ++++++++++++++++++++-
 pkgs/development/libraries/skia/m87.nix     |  3 +++
 2 files changed, 24 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/skia/generic.nix b/pkgs/development/libraries/skia/generic.nix
index 3a689f548c32..6ccfd2bcf8b1 100644
--- a/pkgs/development/libraries/skia/generic.nix
+++ b/pkgs/development/libraries/skia/generic.nix
@@ -21,6 +21,7 @@
 , rev
 , hash
 , depSrcs
+, extraHeaders ? [ ]
 }:
 
 stdenv.mkDerivation {
@@ -52,6 +53,13 @@ stdenv.mkDerivation {
     zlib
   ];
 
+  postPatch = ''
+    # Fix references to gn
+    substituteInPlace gn/find_headers.py \
+      --replace "gn              = sys.argv[1]" \
+                "gn = '${gn}/bin/gn'"
+  '';
+
   preConfigure = with depSrcs; ''
     mkdir -p third_party/externals
     ln -s ${angle2} third_party/externals/angle2
@@ -64,11 +72,13 @@ stdenv.mkDerivation {
     "is_debug=false"
     "is_official_build=true"
     "extra_cflags=[\"-I${harfbuzzFull.dev}/include/harfbuzz\"]"
+    "skia_enable_tools=true"
   ];
 
   ninjaFlags = [
     "skia"
     "modules"
+    "skia.h"
   ];
 
   installPhase = ''
@@ -80,7 +90,17 @@ stdenv.mkDerivation {
     mkdir -p $out
     cp -r --parents -t $out/ \
       include \
-      out/Release/libskia.a
+      modules/*/include \
+      modules/skottie/src/text/SkottieShaper.h \
+      src/core/SkLRUCache.h \
+      src/core/SkTInternalLList.h \
+      src/utils/SkJSON.h \
+      src/utils/SkJSONWriter.h \
+      out/Release/libskia.a \
+      out/Release/gen/skia.h
+  '' + lib.optionalString (extraHeaders != []) ''
+    cp --parents -t $out/ ${lib.escapeShellArgs extraHeaders}
+  '' + ''
 
     runHook postInstall
   '';
diff --git a/pkgs/development/libraries/skia/m87.nix b/pkgs/development/libraries/skia/m87.nix
index c6105159a3ba..2d3f1182350c 100644
--- a/pkgs/development/libraries/skia/m87.nix
+++ b/pkgs/development/libraries/skia/m87.nix
@@ -5,6 +5,9 @@
   rev = "b95f800a2cc333528cab2e5fd4047b3539729e8a";  # chrome/m87 branch
   hash = "sha256-PXBilKdU4/PWwwBdk0x4tMkAkz1yMrDMPZQBYCmEjao=";
   depSrcs = import ./skia-deps-m87.nix { inherit fetchgit; };
+  extraHeaders = [
+    "src/sksl/SkSLExternalValue.h"
+  ];
 }).overrideAttrs (oldAttrs: {
   patches = (oldAttrs.patches or [ ]) ++ [
     # Fixes compilation on GCC 12
