From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: rename "withX" option to "x11Support"
Date: Thu, 16 Jun 2022 02:42:15 +0000
Message-ID: <177832.patch.fd16dc674309@nixpkgs.nixlore.dev>
In-Reply-To: <177832@nixpkgs.nixlore.dev>
References: <177832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177832/commits/fd16dc674309ade906067b8f8348f2a042612f7e
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some packages used "withX" option to enable or disable support for x11, but
most were using x11Support. This commit makes them all uniform.

This is no-rebuild commit.
---
 pkgs/applications/editors/emacs/generic.nix   | 32 +++++++++----------
 .../virtualization/open-vm-tools/default.nix  |  6 ++--
 .../libraries/libAfterImage/default.nix       |  6 ++--
 pkgs/tools/graphics/gnuplot/default.nix       |  8 ++---
 pkgs/top-level/all-packages.nix               |  4 +--
 5 files changed, 28 insertions(+), 28 deletions(-)

diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
index b1c8a8d6cc9b..265ca8c302d6 100644
--- a/pkgs/applications/editors/emacs/generic.nix
+++ b/pkgs/applications/editors/emacs/generic.nix
@@ -15,7 +15,7 @@
 , libgccjit, targetPlatform, makeWrapper # native-comp params
 , fetchFromSavannah
 , systemd ? null
-, withX ? !stdenv.isDarwin
+, x11Support ? !stdenv.isDarwin
 , withNS ? stdenv.isDarwin
 , withGTK2 ? false, gtk2-x11 ? null
 , withGTK3 ? true, gtk3-x11 ? null, gsettings-desktop-schemas ? null
@@ -31,7 +31,7 @@
 , withToolkitScrollBars ? true
 , withPgtk ? false
 , withXinput2 ? false
-, withImageMagick ? lib.versionOlder version "27" && (withX || withNS)
+, withImageMagick ? lib.versionOlder version "27" && (x11Support || withNS)
 , toolkit ? (
   if withGTK2 then "gtk2"
   else if withGTK3 then "gtk3"
@@ -42,10 +42,10 @@
 
 assert (libXft != null) -> libpng != null;      # probably a bug
 assert stdenv.isDarwin -> libXaw != null;       # fails to link otherwise
-assert withNS -> !withX;
+assert withNS -> !x11Support;
 assert withNS -> stdenv.isDarwin;
-assert (withGTK2 && !withNS) -> withX;
-assert (withGTK3 && !withNS) -> withX;
+assert (withGTK2 && !withNS) -> x11Support;
+assert (withGTK3 && !withNS) -> x11Support;
 assert withGTK2 -> !withGTK3 && gtk2-x11 != null;
 assert withGTK3 -> !withGTK2 && gtk3-x11 != null;
 assert withXwidgets -> withGTK3 && webkitgtk != null;
@@ -55,7 +55,7 @@ let emacs = stdenv.mkDerivation (lib.optionalAttrs nativeComp {
   NATIVE_FULL_AOT = "1";
   LIBRARY_PATH = "${lib.getLib stdenv.cc.libc}/lib";
 } // {
-  pname = pname + lib.optionalString ( !withX && !withNS && !withGTK2 && !withGTK3 ) "-nox";
+  pname = pname + lib.optionalString ( !x11Support && !withNS && !withGTK2 && !withGTK3 ) "-nox";
   inherit version;
 
   patches = patches fetchpatch;
@@ -122,23 +122,23 @@ let emacs = stdenv.mkDerivation (lib.optionalAttrs nativeComp {
 
   nativeBuildInputs = [ pkg-config makeWrapper ]
     ++ lib.optionals srcRepo [ autoreconfHook texinfo ]
-    ++ lib.optional (withX && (withGTK3 || withXwidgets)) wrapGAppsHook;
+    ++ lib.optional (x11Support && (withGTK3 || withXwidgets)) wrapGAppsHook;
 
   buildInputs =
     [ ncurses gconf libxml2 gnutls alsa-lib acl gpm gettext jansson harfbuzz.dev ]
     ++ lib.optionals stdenv.isLinux [ dbus libselinux systemd ]
-    ++ lib.optionals withX
+    ++ lib.optionals x11Support
       [ xlibsWrapper libXaw Xaw3d libXpm libpng libjpeg giflib libtiff libXft
         gconf cairo ]
-    ++ lib.optionals (withX || withNS) [ librsvg ]
+    ++ lib.optionals (x11Support || withNS) [ librsvg ]
     ++ lib.optionals withImageMagick [ imagemagick ]
-    ++ lib.optionals (stdenv.isLinux && withX) [ m17n_lib libotf ]
-    ++ lib.optional (withX && withGTK2) gtk2-x11
-    ++ lib.optionals (withX && withGTK3) [ gtk3-x11 gsettings-desktop-schemas ]
-    ++ lib.optional (withX && withMotif) motif
+    ++ lib.optionals (stdenv.isLinux && x11Support) [ m17n_lib libotf ]
+    ++ lib.optional (x11Support && withGTK2) gtk2-x11
+    ++ lib.optionals (x11Support && withGTK3) [ gtk3-x11 gsettings-desktop-schemas ]
+    ++ lib.optional (x11Support && withMotif) motif
     ++ lib.optional withSQLite3 sqlite
     ++ lib.optional withWebP libwebp
-    ++ lib.optionals (withX && withXwidgets) [ webkitgtk glib-networking ]
+    ++ lib.optionals (x11Support && withXwidgets) [ webkitgtk glib-networking ]
     ++ lib.optionals withNS [ AppKit GSS ImageIO ]
     ++ lib.optionals stdenv.isDarwin [ sigtool ]
     ++ lib.optionals nativeComp [ libgccjit ];
@@ -153,7 +153,7 @@ let emacs = stdenv.mkDerivation (lib.optionalAttrs nativeComp {
       (lib.withFeature withNS "ns")) ++
     (if withNS
       then [ "--disable-ns-self-contained" ]
-    else if withX
+    else if x11Support
       then [ "--with-x-toolkit=${toolkit}" "--with-xft" "--with-cairo" ]
       else [ "--with-x=no" "--with-xpm=no" "--with-jpeg=no" "--with-png=no"
              "--with-gif=no" "--with-tiff=no" ])
@@ -206,7 +206,7 @@ let emacs = stdenv.mkDerivation (lib.optionalAttrs nativeComp {
 
   postFixup = lib.concatStringsSep "\n" [
 
-    (lib.optionalString (stdenv.isLinux && withX && toolkit == "lucid") ''
+    (lib.optionalString (stdenv.isLinux && x11Support && toolkit == "lucid") ''
       patchelf --set-rpath \
         "$(patchelf --print-rpath "$out/bin/emacs"):${lib.makeLibraryPath [ libXcursor ]}" \
         "$out/bin/emacs"
diff --git a/pkgs/applications/virtualization/open-vm-tools/default.nix b/pkgs/applications/virtualization/open-vm-tools/default.nix
index 02c25dd86bd4..a000cc4f1f12 100644
--- a/pkgs/applications/virtualization/open-vm-tools/default.nix
+++ b/pkgs/applications/virtualization/open-vm-tools/default.nix
@@ -3,7 +3,7 @@
 , libX11, libXext, libXinerama, libXi, libXrender, libXrandr, libXtst
 , pkg-config, glib, gdk-pixbuf-xlib, gtk3, gtkmm3, iproute2, dbus, systemd, which
 , libdrm, udev, util-linux
-, withX ? true
+, x11Support ? true
 }:
 
 stdenv.mkDerivation rec {
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ autoreconfHook makeWrapper pkg-config ];
   buildInputs = [ fuse3 glib icu libdnet libdrm libmspack libtirpc openssl pam procps rpcsvc-proto udev xercesc ]
-      ++ lib.optionals withX [ gdk-pixbuf-xlib gtk3 gtkmm3 libX11 libXext libXinerama libXi libXrender libXrandr libXtst ];
+      ++ lib.optionals x11Support [ gdk-pixbuf-xlib gtk3 gtkmm3 libX11 libXext libXinerama libXi libXrender libXrandr libXtst ];
 
   postPatch = ''
      sed -i 's,etc/vmware-tools,''${prefix}/etc/vmware-tools,' Makefile.am
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
     "--without-xmlsecurity"
     "--with-udev-rules-dir=${placeholder "out"}/lib/udev/rules.d"
     "--with-fuse=fuse3"
-  ] ++ lib.optional (!withX) "--without-x";
+  ] ++ lib.optional (!x11Support) "--without-x";
 
   enableParallelBuilding = true;
 
diff --git a/pkgs/development/libraries/libAfterImage/default.nix b/pkgs/development/libraries/libAfterImage/default.nix
index b414d79b0ad2..3ea68e5c7561 100644
--- a/pkgs/development/libraries/libAfterImage/default.nix
+++ b/pkgs/development/libraries/libAfterImage/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchurl, fetchpatch, autoreconfHook, giflib, libjpeg, libpng, libX11, zlib
 , static ? stdenv.hostPlatform.isStatic
-, withX ? !stdenv.isDarwin }:
+, x11Support ? !stdenv.isDarwin }:
 
 stdenv.mkDerivation {
   pname = "libAfterImage";
@@ -58,7 +58,7 @@ stdenv.mkDerivation {
   patchFlags = [ "-p0" ];
 
   nativeBuildInputs = [ autoreconfHook ];
-  buildInputs = [ giflib libjpeg libpng zlib ] ++ lib.optional withX libX11;
+  buildInputs = [ giflib libjpeg libpng zlib ] ++ lib.optional x11Support libX11;
 
   preConfigure = ''
     rm -rf {libjpeg,libpng,libungif,zlib}/
@@ -74,7 +74,7 @@ stdenv.mkDerivation {
     "--disable-mmx-optimization"
     "--${if static then "enable" else "disable"}-staticlibs"
     "--${if !static then "enable" else "disable"}-sharedlibs"
-  ] ++ lib.optional withX "--with-x";
+  ] ++ lib.optional x11Support "--with-x";
 
   meta = with lib; {
     homepage = "http://www.afterstep.org/afterimage/";
diff --git a/pkgs/tools/graphics/gnuplot/default.nix b/pkgs/tools/graphics/gnuplot/default.nix
index e29e259b1346..75e4b70bf653 100644
--- a/pkgs/tools/graphics/gnuplot/default.nix
+++ b/pkgs/tools/graphics/gnuplot/default.nix
@@ -17,7 +17,7 @@
 
 assert libX11 != null -> (fontconfig != null && gnused != null && coreutils != null);
 let
-  withX = libX11 != null && !aquaterm && !stdenv.isDarwin;
+  x11Support = libX11 != null && !aquaterm && !stdenv.isDarwin;
 in
 (if withQt then mkDerivation else stdenv.mkDerivation) rec {
   pname = "gnuplot";
@@ -35,7 +35,7 @@ in
     ++ lib.optional withTeXLive (texlive.combine { inherit (texlive) scheme-small; })
     ++ lib.optional withLua lua
     ++ lib.optional withCaca libcaca
-    ++ lib.optionals withX [ libX11 libXpm libXt libXaw ]
+    ++ lib.optionals x11Support [ libX11 libXpm libXt libXaw ]
     ++ lib.optionals withQt [ qtbase qtsvg ]
     ++ lib.optional withWxGTK wxGTK;
 
@@ -45,14 +45,14 @@ in
   '';
 
   configureFlags = [
-    (if withX then "--with-x" else "--without-x")
+    (if x11Support then "--with-x" else "--without-x")
     (if withQt then "--with-qt=qt5" else "--without-qt")
     (if aquaterm then "--with-aquaterm" else "--without-aquaterm")
   ] ++ lib.optional withCaca "--with-caca";
 
   CXXFLAGS = lib.optionalString (stdenv.isDarwin && withQt) "-std=c++11";
 
-  postInstall = lib.optionalString withX ''
+  postInstall = lib.optionalString x11Support ''
     wrapProgram $out/bin/gnuplot \
        --prefix PATH : '${gnused}/bin' \
        --prefix PATH : '${coreutils}/bin' \
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 09faa28ac730..7a489cf1d352 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23562,7 +23562,7 @@ with pkgs;
   ocf-resource-agents = callPackage ../os-specific/linux/ocf-resource-agents { };
 
   open-vm-tools = callPackage ../applications/virtualization/open-vm-tools { };
-  open-vm-tools-headless = open-vm-tools.override { withX = false; };
+  open-vm-tools-headless = open-vm-tools.override { x11Support = false; };
 
   air = callPackage ../development/tools/air { };
 
@@ -26099,7 +26099,7 @@ with pkgs;
   };
 
   emacs28-nox = lowPrio (emacs28.override {
-    withX = false;
+    x11Support = false;
     withNS = false;
     withGTK2 = false;
     withGTK3 = false;
