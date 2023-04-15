From: "Kylie McClain" <kylie@somas.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hackneyed: backport ImageMagick 7 support
Date: Sat, 15 Apr 2023 22:08:07 +0000
Message-ID: <226358.patch.f36afd6d518e@nixpkgs.nixlore.dev>
In-Reply-To: <226358@nixpkgs.nixlore.dev>
References: <226358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226358/commits/f36afd6d518e8f9c8daabd1e616695708aa0afbc
X-GitHub-Login: somasis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently requires allowing usage of `imagemagick-6.9.12-68`,
which is marked insecure.
---
 pkgs/data/icons/hackneyed/default.nix         |  9 ++--
 pkgs/data/icons/hackneyed/imagemagick-7.patch | 45 +++++++++++++++++++
 2 files changed, 51 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/data/icons/hackneyed/imagemagick-7.patch

diff --git a/pkgs/data/icons/hackneyed/default.nix b/pkgs/data/icons/hackneyed/default.nix
index 74aedaa3786e..49c071014124 100644
--- a/pkgs/data/icons/hackneyed/default.nix
+++ b/pkgs/data/icons/hackneyed/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchzip, stdenvNoCC, fetchFromGitLab, xcursorgen, imagemagick6, inkscape }:
+{ lib, stdenvNoCC, fetchFromGitLab, fetchpatch, imagemagick, inkscape, xcursorgen }:
 
 stdenvNoCC.mkDerivation rec {
   pname = "hackneyed";
@@ -8,10 +8,13 @@ stdenvNoCC.mkDerivation rec {
     owner = "Enthymeme";
     repo = "hackneyed-x11-cursors";
     rev = version;
-    sha256 = "sha256-Wtrw/EzxCj4cAyfdBp0OJE4+c6FouW7+b6nFTLxdXNY=";
+    hash = "sha256-Wtrw/EzxCj4cAyfdBp0OJE4+c6FouW7+b6nFTLxdXNY=";
   };
 
-  buildInputs = [ imagemagick6 inkscape xcursorgen ];
+  # Backport ImageMagick 7 support; remove on the next release
+  patches = [ ./imagemagick-7.patch ];
+
+  buildInputs = [ imagemagick inkscape xcursorgen ];
 
   postPatch = ''
     patchShebangs *.sh
diff --git a/pkgs/data/icons/hackneyed/imagemagick-7.patch b/pkgs/data/icons/hackneyed/imagemagick-7.patch
new file mode 100644
index 000000000000..6f4f16471e39
--- /dev/null
+++ b/pkgs/data/icons/hackneyed/imagemagick-7.patch
@@ -0,0 +1,45 @@
+From 91168872fb65c35b1273f294475552a954147ebb Mon Sep 17 00:00:00 2001
+From: Richard Ferreira <richardleoferreira@outlook.com>
+Date: Fri, 24 Mar 2023 17:54:21 -0300
+Subject: [PATCH] quick-and-dirty ImageMagick 7 port
+
+---
+ Makefile  | 4 +++-
+ png2cur.c | 6 +++++-
+ 2 files changed, 8 insertions(+), 2 deletions(-)
+
+diff --git a/Makefile b/Makefile
+index 047428f..2b74dcb 100644
+--- a/Makefile
++++ b/Makefile
+@@ -432,7 +432,9 @@ all.large.left: $(LCURSORS_LARGE) $(COMMON_LARGE) $(LCURSORS_ANIMATED_LARGE) $(C
+ 	$(XCURSORGEN) $< $@
+ 
+ png2cur: png2cur.c
+-	$(CC) -std=c99 -Wall -Werror -pedantic -g -o png2cur png2cur.c -lm `pkg-config --cflags --libs libpng MagickWand`
++	$(CC) -std=c99 -Wall -Werror -pedantic -g -o png2cur png2cur.c \
++		-lm `pkg-config --cflags --libs libpng MagickWand` \
++		-DWAND_VERSION="`pkg-config --modversion MagickWand|tr -d .`"
+ 
+ animaker: animaker.c
+ 	$(CC) -std=c99 -Wall -Werror -pedantic -g -o animaker animaker.c
+diff --git a/png2cur.c b/png2cur.c
+index 99e99f1..71b416f 100644
+--- a/png2cur.c
++++ b/png2cur.c
+@@ -47,7 +47,11 @@
+ #include <png.h>
+ #include <sys/stat.h>
+ #include <math.h>
+-#include <wand/magick_wand.h>
++#if WAND_VERSION >= 700
++# include <MagickWand/MagickWand.h>
++#else
++# include <wand/magick_wand.h>
++#endif
+ 
+ #define ICONMAX			1024
+ #define PNG_BYTES		8
+-- 
+GitLab
+
