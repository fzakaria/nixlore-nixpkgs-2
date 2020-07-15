From: "Matt Bagnara" <mbagnara@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pinentry: 1.1.0 -> 2020-07-17
Date: Wed, 15 Jul 2020 19:19:28 +0000
Message-ID: <93196.patch.88613862a589@nixpkgs.nixlore.dev>
In-Reply-To: <93196@nixpkgs.nixlore.dev>
References: <93196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93196/commits/88613862a58945892c24440c5e920d9c43f5e22c
X-GitHub-Login: bagnaram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/security/pinentry/autoconf-ar.patch | 35 -------------------
 pkgs/tools/security/pinentry/default.nix      | 19 +++++-----
 pkgs/top-level/all-packages.nix               |  1 +
 3 files changed, 12 insertions(+), 43 deletions(-)
 delete mode 100644 pkgs/tools/security/pinentry/autoconf-ar.patch

diff --git a/pkgs/tools/security/pinentry/autoconf-ar.patch b/pkgs/tools/security/pinentry/autoconf-ar.patch
deleted file mode 100644
index 6f531cfce325..000000000000
--- a/pkgs/tools/security/pinentry/autoconf-ar.patch
+++ /dev/null
@@ -1,35 +0,0 @@
-diff -ur a/configure.ac b/configure.ac
---- a/configure.ac	2019-09-14 11:30:11.584847746 +0000
-+++ b/configure.ac	2019-09-14 11:31:26.692355265 +0000
-@@ -81,6 +81,7 @@
- AC_PROG_CPP
- AC_PROG_INSTALL
- AC_PROG_RANLIB
-+AC_CHECK_TOOL(AR, ar)
- # We need to check for cplusplus here because we may not do the test
- # for Qt and autoconf does does not allow that.
- AC_PROG_CXX
-diff -ur a/pinentry/Makefile.in b/pinentry/Makefile.in
---- a/pinentry/Makefile.in	2017-12-03 17:43:23.000000000 +0000
-+++ b/pinentry/Makefile.in	2019-09-14 11:32:02.532000236 +0000
-@@ -113,7 +113,7 @@
- CONFIG_CLEAN_FILES =
- CONFIG_CLEAN_VPATH_FILES =
- LIBRARIES = $(noinst_LIBRARIES)
--AR = ar
-+AR = @AR@
- ARFLAGS = cru
- AM_V_AR = $(am__v_AR_@AM_V@)
- am__v_AR_ = $(am__v_AR_@AM_DEFAULT_V@)
-diff -ur a/secmem/Makefile.in b/secmem/Makefile.in
---- a/secmem/Makefile.in	2017-12-03 17:43:23.000000000 +0000
-+++ b/secmem/Makefile.in	2019-09-14 11:31:58.764934552 +0000
-@@ -113,7 +113,7 @@
- CONFIG_CLEAN_FILES =
- CONFIG_CLEAN_VPATH_FILES =
- LIBRARIES = $(noinst_LIBRARIES)
--AR = ar
-+AR = @AR@
- ARFLAGS = cru
- AM_V_AR = $(am__v_AR_@AM_V@)
- am__v_AR_ = $(am__v_AR_@AM_DEFAULT_V@)
diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
index a72e8f9f5b2a..7439f25ba812 100644
--- a/pkgs/tools/security/pinentry/default.nix
+++ b/pkgs/tools/security/pinentry/default.nix
@@ -1,8 +1,9 @@
-{ fetchurl, mkDerivation, fetchpatch, stdenv, lib, pkgconfig, autoreconfHook, wrapGAppsHook
+{ fetchurl, texinfo, fetchgit, mkDerivation, fetchpatch, stdenv, lib, pkgconfig, autoreconfHook, wrapGAppsHook
 , libgpgerror, libassuan, qtbase, wrapQtAppsHook
 , ncurses, gtk2, gcr
+, callPackage, efl ? null
 , libcap ? null, libsecret ? null
-, enabledFlavors ? [ "curses" "tty" "gtk2" "qt" "emacs" ] ++ lib.optionals stdenv.isLinux [ "gnome3" ]
+, enabledFlavors ? [ "curses" "tty" "gtk2" "qt" "emacs" "efl" ] ++ lib.optionals stdenv.isLinux [ "gnome3" ]
 }:
 
 with stdenv.lib;
@@ -35,20 +36,22 @@ let
     gnome3 = { bin = "gnome3"; flag = "gnome3"; buildInputs = [ gcr ]; nativeBuildInputs = [ wrapGAppsHook ]; };
     qt = { bin = "qt"; flag = "qt"; buildInputs = [ qtbase ]; nativeBuildInputs = [ wrapQtAppsHook ]; };
     emacs = { bin = "emacs"; flag = "emacs"; buildInputs = []; };
+    efl = { bin = "efl"; flag = "efl"; buildInputs = [ efl ]; };
   };
 
 in
 
 pinentryMkDerivation rec {
   pname = "pinentry";
-  version = "1.1.0";
+  version = "unstable-2020-07-17";
 
-  src = fetchurl {
-    url = "mirror://gnupg/pinentry/${pname}-${version}.tar.bz2";
-    sha256 = "0w35ypl960pczg5kp6km3dyr000m1hf0vpwwlh72jjkjza36c1v8";
+  src = fetchgit {
+    url = "https://dev.gnupg.org/source/pinentry.git";
+    rev = "ae584040d14a4d7d6eed8be77844126130ef0118";
+    sha256 = "1k8j8c1v8f641p7gc8l6p3mjabqpshx4f9wqyvhzk8hz18dvhhjf";
   };
 
-  nativeBuildInputs = [ pkgconfig autoreconfHook ]
+  nativeBuildInputs = [ pkgconfig autoreconfHook texinfo ]
     ++ concatMap(f: flavorInfo.${f}.nativeBuildInputs or []) enabledFlavors;
   buildInputs = [ libgpgerror libassuan libcap libsecret ]
     ++ concatMap(f: flavorInfo.${f}.buildInputs or []) enabledFlavors;
@@ -57,7 +60,6 @@ pinentryMkDerivation rec {
   dontWrapQtApps = true;
 
   patches = [
-    ./autoconf-ar.patch
   ] ++ optionals (elem "gtk2" enabledFlavors) [
     (fetchpatch {
       url = "https://salsa.debian.org/debian/pinentry/raw/debian/1.1.0-1/debian/patches/0007-gtk2-When-X11-input-grabbing-fails-try-again-over-0..patch";
@@ -66,6 +68,7 @@ pinentryMkDerivation rec {
   ];
 
   configureFlags = [
+    "--enable-maintainer-mode" # run the missing script https://autotools.io/automake/maintainer.html
     (mkWith   (libcap != null)    "libcap")
     (mkEnable (libsecret != null) "libsecret")
   ] ++ (map mkEnablePinentry (attrNames flavorInfo));
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 65e7818736d3..394644e1b06f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6439,6 +6439,7 @@ in
   pinentry-gtk2 = (stdenv.lib.getOutput "gtk2" pinentry);
   pinentry-qt = (stdenv.lib.getOutput "qt" pinentry);
   pinentry-gnome = (stdenv.lib.getOutput "gnome3" pinentry);
+  pinentry-efl = (stdenv.lib.getOutput "efl" pinentry);
 
   pinentry_mac = callPackage ../tools/security/pinentry/mac.nix {
     inherit (darwin.apple_sdk.frameworks) Cocoa;
