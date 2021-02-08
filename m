From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] openbox-menu: cosmetic changes
Date: Mon, 08 Feb 2021 01:04:51 +0000
Message-ID: <112352.patch.c22b718a289a@nixpkgs.nixlore.dev>
In-Reply-To: <112352@nixpkgs.nixlore.dev>
References: <112352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112352/commits/c22b718a289a13e658342fc8805a5b8406e8216e
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/openbox-menu/000-enable-svg.patch    | 11 ++++++++++
 .../misc/openbox-menu/default.nix             | 22 +++++++++++++------
 .../misc/openbox-menu/with-svg.patch          | 11 ----------
 3 files changed, 26 insertions(+), 18 deletions(-)
 create mode 100644 pkgs/applications/misc/openbox-menu/000-enable-svg.patch
 delete mode 100644 pkgs/applications/misc/openbox-menu/with-svg.patch

diff --git a/pkgs/applications/misc/openbox-menu/000-enable-svg.patch b/pkgs/applications/misc/openbox-menu/000-enable-svg.patch
new file mode 100644
index 000000000000..dd6710f5cfc9
--- /dev/null
+++ b/pkgs/applications/misc/openbox-menu/000-enable-svg.patch
@@ -0,0 +1,11 @@
+--- a/Makefile.old	2013-12-11 06:39:44.397358610 +0100
++++ b/Makefile	2013-12-11 06:39:51.082275037 +0100
+@@ -7,7 +7,7 @@
+ CFLAGS+=-DWITH_ICONS
+ # Uncomment this line if Openbox can display SVG icons 
+ # Check SVG support with '$ ldd /usr/bin/openbox | grep svg', librsvg must appear..
+-# CFLAGS+=-DWITH_SVG
++CFLAGS+=-DWITH_SVG
+ 
+ prefix= /usr/local
+ DESTDIR ?= $(prefix)
diff --git a/pkgs/applications/misc/openbox-menu/default.nix b/pkgs/applications/misc/openbox-menu/default.nix
index 9d2695f97fff..71c7903dfe22 100644
--- a/pkgs/applications/misc/openbox-menu/default.nix
+++ b/pkgs/applications/misc/openbox-menu/default.nix
@@ -1,4 +1,11 @@
-{ lib, stdenv, fetchurl, pkg-config, glib, gtk2, menu-cache }:
+{ lib
+, stdenv
+, fetchurl
+, pkg-config
+, glib
+, gtk2
+, menu-cache
+}:
 
 stdenv.mkDerivation rec {
   pname = "openbox-menu";
@@ -12,11 +19,12 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ glib gtk2 menu-cache ];
 
-  patches = [ ./with-svg.patch ];
+  # Enables SVG support by uncommenting the Makefile
+  patches = [ ./000-enable-svg.patch ];
 
-  installPhase = "make install prefix=$out";
+  installFlags = [ "prefix=${placeholder "out"}" ];
 
-  meta = {
+  meta = with lib; {
     homepage = "http://fabrice.thiroux.free.fr/openbox-menu_en.html";
     description = "Dynamic XDG menu generator for Openbox";
     longDescription = ''
@@ -24,8 +32,8 @@ stdenv.mkDerivation rec {
       dynamic menu listing installed applications. Most of the work is done by
       the LXDE library menu-cache.
     '';
-    license = lib.licenses.gpl3;
-    maintainers = [ lib.maintainers.romildo ];
-    platforms   = lib.platforms.unix;
+    license = licenses.gpl3Plus;
+    maintainers = [ maintainers.romildo ];
+    platforms   = platforms.unix;
   };
 }
diff --git a/pkgs/applications/misc/openbox-menu/with-svg.patch b/pkgs/applications/misc/openbox-menu/with-svg.patch
deleted file mode 100644
index dd6710f5cfc9..000000000000
--- a/pkgs/applications/misc/openbox-menu/with-svg.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/Makefile.old	2013-12-11 06:39:44.397358610 +0100
-+++ b/Makefile	2013-12-11 06:39:51.082275037 +0100
-@@ -7,7 +7,7 @@
- CFLAGS+=-DWITH_ICONS
- # Uncomment this line if Openbox can display SVG icons 
- # Check SVG support with '$ ldd /usr/bin/openbox | grep svg', librsvg must appear..
--# CFLAGS+=-DWITH_SVG
-+CFLAGS+=-DWITH_SVG
- 
- prefix= /usr/local
- DESTDIR ?= $(prefix)
