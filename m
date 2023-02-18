From: "Joachim Breitner" <mail@joachim-breitner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Resurrect patch, use substituteInPlace
Date: Sat, 18 Feb 2023 21:49:46 +0000
Message-ID: <217012.patch.7c49406937f3@nixpkgs.nixlore.dev>
In-Reply-To: <217012@nixpkgs.nixlore.dev>
References: <217012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217012/commits/7c49406937f321638cec335d91a5d39804816a52
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4946fc21e2b989ed8a0b58402dfd49e9f40c8655)
---
 pkgs/tools/graphics/ploticus/default.nix           |  9 +++++++--
 pkgs/tools/graphics/ploticus/set-prefabs-dir.patch | 11 +++++++++++
 2 files changed, 18 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/tools/graphics/ploticus/set-prefabs-dir.patch

diff --git a/pkgs/tools/graphics/ploticus/default.nix b/pkgs/tools/graphics/ploticus/default.nix
index 69a5bb5436d5..db12bad2320b 100644
--- a/pkgs/tools/graphics/ploticus/default.nix
+++ b/pkgs/tools/graphics/ploticus/default.nix
@@ -23,12 +23,19 @@ stdenv.mkDerivation (finalAttrs: {
     # Replace hardcoded FHS path with $out.
     ./ploticus-install.patch
 
+    # Set the location of the PREFABS directory.
+    ./set-prefabs-dir.patch
+
     # Use gd from Nixpkgs instead of the vendored one.
     # This is required for non-ASCII fonts to work:
     # http://ploticus.sourceforge.net/doc/fonts.html
     ./use-gd-package.patch
   ];
 
+  postPatch = ''
+    substituteInPlace src/pl.h --subst-var out
+  '';
+
   buildInputs = [
     zlib
     libX11
@@ -42,8 +49,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   preBuild = ''
     cd src
-    # Set the location of the PREFABS directory.
-    sed -i -e 's,PREFABS_DIR "",PREFABS_DIR "'$out'/share/ploticus/prefabs",' pl.h
   '';
   makeFlags = [ "CC=cc" ];
 
diff --git a/pkgs/tools/graphics/ploticus/set-prefabs-dir.patch b/pkgs/tools/graphics/ploticus/set-prefabs-dir.patch
new file mode 100644
index 000000000000..82871654fdea
--- /dev/null
+++ b/pkgs/tools/graphics/ploticus/set-prefabs-dir.patch
@@ -0,0 +1,11 @@
+--- a/src/pl.h
++++ b/src/pl.h
+@@ -8,7 +8,7 @@
+ #include <stdlib.h>
+ #include "plg.h"
+ 
+-#define PREFABS_DIR ""  	 /* INSTALLERS can set this to a valid pathname, so that users don't need to set PLOTICUS_PREFABS env var */
++#define PREFABS_DIR "@out@/share/ploticus/prefabs"  	 /* INSTALLERS can set this to a valid pathname, so that users don't need to set PLOTICUS_PREFABS env var */
+ 
+ #define PLVERSION "2.42-May2013" /* see also the Copyright page, and page headers and footers */
+ 
