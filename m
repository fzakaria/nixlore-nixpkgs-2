From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk/3.x.nix: fix cross-compilation
Date: Tue, 29 Mar 2022 10:14:42 +0000
Message-ID: <166219.patch.6d5b175c5231@nixpkgs.nixlore.dev>
In-Reply-To: <166219@nixpkgs.nixlore.dev>
References: <166219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166219/commits/6d5b175c5231b6e1462f72bdb464010f3675968b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently pkgsCross.aarch64-multiplatform.gtk3 fails for a few
reasons:

  * gtk-doc does not deal well with cross compilation, so we disable
    the docs when cross-compiling.

  * a few of the buildInputs are executed at runtime: gdk-pixbuf,
    glib, and (if waylandSupport==true) wayland-scanner, so we move
    those to nativeBuildInputs

  * introspection data is broken for cross-compilation (see #166199)
    so we disable it with -Dintrospection=false.

  * gtk3's post-install script, build-aux/meson/post-install.py, was
    written without any consideration at all for cross-compilation.
    So we need to substituteInPlace it in three places and also pass
    it a different PKG_CONFIG_PATH.

With this commit, and #166199 I am able to successfully build
pkgsCross.aarch64-multiplatform.gtk3 on an x86_64 host.

Many of the conditionals are written in slightly-nonstandard form (if
.. then null else ...) to ensure that this commit will not cause a
mass-rebuild of all the non-cross-compiled packages that depend on
gtk3.
---
 pkgs/development/libraries/gtk/3.x.nix | 29 ++++++++++++++++++++++++--
 1 file changed, 27 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
index c736c5cc7617..ce5e31d3e565 100644
--- a/pkgs/development/libraries/gtk/3.x.nix
+++ b/pkgs/development/libraries/gtk/3.x.nix
@@ -2,6 +2,9 @@
 , stdenv
 , substituteAll
 , fetchurl
+, buildPackages
+, pkgsBuildBuild
+, pkgsBuildTarget
 , pkg-config
 , gettext
 , docbook-xsl-nons
@@ -39,7 +42,7 @@
 , wayland-protocols
 , xineramaSupport ? stdenv.isLinux
 , cupsSupport ? stdenv.isLinux
-, withGtkDoc ? stdenv.isLinux
+, withGtkDoc ? stdenv.isLinux && stdenv.buildPlatform == stdenv.hostPlatform
 , cups
 , AppKit
 , Cocoa
@@ -88,6 +91,8 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     gettext
     gobject-introspection
+    buildPackages.gdk-pixbuf
+    buildPackages.glib       # for glib-compile-schemas
     makeWrapper
     meson
     ninja
@@ -100,10 +105,13 @@ stdenv.mkDerivation rec {
     gtk-doc
     # For xmllint
     libxml2
+  ] ++ lib.optionals waylandSupport [
+    buildPackages.wayland  # for wayland-scanner
   ];
 
   buildInputs = [
     libxkbcommon
+    pkg-config
     (libepoxy.override { inherit x11Support; })
     isocodes
   ] ++ lib.optionals stdenv.isDarwin [
@@ -151,6 +159,8 @@ stdenv.mkDerivation rec {
     "-Dbroadway_backend=${lib.boolToString broadwaySupport}"
     "-Dx11_backend=${lib.boolToString x11Support}"
     "-Dquartz_backend=${lib.boolToString (stdenv.isDarwin && !x11Support)}"
+  ] ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+    "-Dintrospection=false"
   ];
 
   doCheck = false; # needs X11
@@ -161,7 +171,14 @@ stdenv.mkDerivation rec {
   # See: https://developer.gnome.org/gtk3/stable/gtk-building.html#extra-configuration-options
   NIX_CFLAGS_COMPILE = "-DG_ENABLE_DEBUG -DG_DISABLE_CAST_CHECKS";
 
-  postPatch = ''
+  postPatch = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
+    substituteInPlace build-aux/meson/post-install.py \
+      --replace "'pkg-config'" "'${pkgsBuildBuild.pkg-config}/bin/pkg-config'"
+    substituteInPlace build-aux/meson/post-install.py \
+      --replace "gtk_bindir = sys.argv[3]" "gtk_bindir = '${buildPackages.gtk3}/bin'"
+    substituteInPlace build-aux/meson/post-install.py \
+      --replace "gtk_query_immodules = os.path.join(gtk_bindir" "gtk_query_immodules = os.path.join('${buildPackages.gtk3.dev}/bin'"
+    '' + ''
     # See https://github.com/NixOS/nixpkgs/issues/132259
     substituteInPlace meson.build \
       --replace "x11_enabled = false" ""
@@ -181,6 +198,14 @@ stdenv.mkDerivation rec {
     patchShebangs ''${files[@]}
   '';
 
+  # build-aux/meson/post-install.py uses pkg-config to search for
+  # programs to be run at build-time, so we need to replace
+  # PKG_CONFIG_PATH (which points to hostPlatform-package .pc's) with
+  # buildPlatform .pc's
+  preInstall = if stdenv.hostPlatform == stdenv.buildPlatform then null else ''
+   export PKG_CONFIG_PATH="${pkgsBuildTarget.glib.dev}/lib/pkgconfig"
+  '';
+
   postInstall = lib.optionalString (!stdenv.isDarwin) ''
     # The updater is needed for nixos env and it's tiny.
     moveToOutput bin/gtk-update-icon-cache "$out"
