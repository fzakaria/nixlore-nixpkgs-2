From: "Maxine Aubrey" <maxeaubrey@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] pangomm: rename to pangomm_1_4, alias
Date: Mon, 06 Sep 2021 12:43:44 +0000
Message-ID: <136893.patch.5396e1d27a69@nixpkgs.nixlore.dev>
In-Reply-To: <136893@nixpkgs.nixlore.dev>
References: <136893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136893/commits/5396e1d27a69de76cd218ef38cbb63360057377a
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/solvespace/default.nix           |  4 +-
 pkgs/applications/misc/workrave/default.nix   |  4 +-
 pkgs/desktops/gnome-2/default.nix             |  2 +-
 pkgs/development/libraries/gtkmm/2.x.nix      |  4 +-
 pkgs/development/libraries/gtkmm/3.x.nix      |  4 +-
 pkgs/development/libraries/pangomm/1.4.nix    | 44 +++++++++++++++++++
 .../development/libraries/pangomm/default.nix | 44 -------------------
 pkgs/top-level/all-packages.nix               |  4 +-
 8 files changed, 55 insertions(+), 55 deletions(-)
 create mode 100644 pkgs/development/libraries/pangomm/1.4.nix
 delete mode 100644 pkgs/development/libraries/pangomm/default.nix

diff --git a/pkgs/applications/graphics/solvespace/default.nix b/pkgs/applications/graphics/solvespace/default.nix
index 73c5a038aab6..373c8e92e024 100644
--- a/pkgs/applications/graphics/solvespace/default.nix
+++ b/pkgs/applications/graphics/solvespace/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchFromGitHub, cmake, pkg-config, zlib, libpng, cairo, freetype
-, json_c, fontconfig, gtkmm3, pangomm, glew, libGLU, xorg, pcre, wrapGAppsHook
+, json_c, fontconfig, gtkmm3, pangomm_1_4, glew, libGLU, xorg, pcre, wrapGAppsHook
 }:
 stdenv.mkDerivation rec {
   pname = "solvespace";
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
   ];
   buildInputs = [
     zlib libpng cairo freetype
-    json_c fontconfig gtkmm3 pangomm glew libGLU
+    json_c fontconfig gtkmm3 pangomm_1_4 glew libGLU
     xorg.libpthreadstubs xorg.libXdmcp pcre
   ];
 
diff --git a/pkgs/applications/misc/workrave/default.nix b/pkgs/applications/misc/workrave/default.nix
index cb355aea9bb1..e10e4bb9b631 100644
--- a/pkgs/applications/misc/workrave/default.nix
+++ b/pkgs/applications/misc/workrave/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchFromGitHub, wrapGAppsHook
 , autoconf, autoconf-archive, automake, gettext, intltool, libtool, pkg-config
 , libICE, libSM, libXScrnSaver, libXtst, cheetah
-, gobject-introspection, glib, glibmm_2_4, gtkmm3, atk, pango, pangomm, cairo
+, gobject-introspection, glib, glibmm_2_4, gtkmm3, atk, pango, pangomm_1_4, cairo
 , cairomm_1_0 , dbus, dbus-glib, gdome2, gstreamer, gst-plugins-base
 , gst-plugins-good, libsigcxx }:
 
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
   ];
   buildInputs = [
     libICE libSM libXScrnSaver libXtst cheetah
-    gobject-introspection glib glibmm_2_4 gtkmm3 atk pango pangomm cairo cairomm_1_0
+    gobject-introspection glib glibmm_2_4 gtkmm3 atk pango pangomm_1_4 cairo cairomm_1_0
     dbus dbus-glib gdome2 gstreamer gst-plugins-base gst-plugins-good libsigcxx
   ];
 
diff --git a/pkgs/desktops/gnome-2/default.nix b/pkgs/desktops/gnome-2/default.nix
index 93b7da6e5318..44195ac88b7e 100644
--- a/pkgs/desktops/gnome-2/default.nix
+++ b/pkgs/desktops/gnome-2/default.nix
@@ -71,7 +71,7 @@ lib.makeScope pkgs.newScope (self: with self; {
 } // lib.optionalAttrs (config.allowAliases or true) {
   inherit (pkgs)
     # GTK Libs
-    glib glibmm_2_4 atk atkmm_1_6 cairo pango pangomm gdk_pixbuf gtkmm2 libcanberra-gtk2
+    glib glibmm_2_4 atk atkmm_1_6 cairo pango pangomm_1_4 gdk_pixbuf gtkmm2 libcanberra-gtk2
 
     # Included for backwards compatibility
     libsoup libwnck2 gtk-doc gnome-doc-utils rarian
diff --git a/pkgs/development/libraries/gtkmm/2.x.nix b/pkgs/development/libraries/gtkmm/2.x.nix
index cbe055234e88..3211b90c3c4d 100644
--- a/pkgs/development/libraries/gtkmm/2.x.nix
+++ b/pkgs/development/libraries/gtkmm/2.x.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, pkg-config, gtk2, glibmm_2_4, cairomm_1_0, pangomm, atkmm_1_6 }:
+{ lib, stdenv, fetchurl, pkg-config, gtk2, glibmm_2_4, cairomm_1_0, pangomm_1_4, atkmm_1_6 }:
 
 stdenv.mkDerivation rec {
   name = "gtkmm-${minVer}.5";
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkg-config ];
 
-  propagatedBuildInputs = [ glibmm_2_4 gtk2 atkmm_1_6 cairomm_1_0 pangomm ];
+  propagatedBuildInputs = [ glibmm_2_4 gtk2 atkmm_1_6 cairomm_1_0 pangomm_1_4 ];
 
   doCheck = true;
 
diff --git a/pkgs/development/libraries/gtkmm/3.x.nix b/pkgs/development/libraries/gtkmm/3.x.nix
index 90f9b3c94fe4..5ab23e12abbf 100644
--- a/pkgs/development/libraries/gtkmm/3.x.nix
+++ b/pkgs/development/libraries/gtkmm/3.x.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, pkg-config, meson, ninja, python3, gtk3, glibmm_2_4, cairomm_1_0, pangomm, atkmm_1_6, epoxy, gnome }:
+{ lib, stdenv, fetchurl, pkg-config, meson, ninja, python3, gtk3, glibmm_2_4, cairomm_1_0, pangomm_1_4, atkmm_1_6, epoxy, gnome }:
 
 stdenv.mkDerivation rec {
   pname = "gtkmm";
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkg-config meson ninja python3 ];
   buildInputs = [ epoxy ];
 
-  propagatedBuildInputs = [ glibmm_2_4 gtk3 atkmm_1_6 cairomm_1_0 pangomm ];
+  propagatedBuildInputs = [ glibmm_2_4 gtk3 atkmm_1_6 cairomm_1_0 pangomm_1_4 ];
 
   # https://bugzilla.gnome.org/show_bug.cgi?id=764521
   doCheck = false;
diff --git a/pkgs/development/libraries/pangomm/1.4.nix b/pkgs/development/libraries/pangomm/1.4.nix
new file mode 100644
index 000000000000..eb92d9460826
--- /dev/null
+++ b/pkgs/development/libraries/pangomm/1.4.nix
@@ -0,0 +1,44 @@
+{ lib, stdenv, fetchurl, pkg-config, meson, ninja, python3, pango, glibmm_2_4, cairomm_1_0, gnome
+, ApplicationServices }:
+
+stdenv.mkDerivation rec {
+  pname = "pangomm";
+  version= "2.46.1";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
+    sha256 = "sha256-yIUBP+YaTFEX/aOVdw1QdWNBHGPkn0o6ztTJ7+NNmXU=";
+  };
+
+  outputs = [ "out" "dev" ];
+
+  nativeBuildInputs = [ pkg-config meson ninja python3 ] ++ lib.optional stdenv.isDarwin [
+    ApplicationServices
+  ];
+  propagatedBuildInputs = [ pango glibmm_2_4 cairomm_1_0 ];
+
+  doCheck = true;
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = pname;
+      versionPolicy = "odd-unstable";
+    };
+  };
+
+  meta = with lib; {
+    description = "C++ interface to the Pango text rendering library";
+    homepage    = "https://www.pango.org/";
+    license     = with licenses; [ lgpl2 lgpl21 ];
+    maintainers = with maintainers; [ lovek323 raskin ];
+    platforms   = platforms.unix;
+
+    longDescription = ''
+      Pango is a library for laying out and rendering of text, with an
+      emphasis on internationalization.  Pango can be used anywhere
+      that text layout is needed, though most of the work on Pango so
+      far has been done in the context of the GTK widget toolkit.
+      Pango forms the core of text and font handling for GTK.
+    '';
+  };
+}
diff --git a/pkgs/development/libraries/pangomm/default.nix b/pkgs/development/libraries/pangomm/default.nix
deleted file mode 100644
index eb92d9460826..000000000000
--- a/pkgs/development/libraries/pangomm/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{ lib, stdenv, fetchurl, pkg-config, meson, ninja, python3, pango, glibmm_2_4, cairomm_1_0, gnome
-, ApplicationServices }:
-
-stdenv.mkDerivation rec {
-  pname = "pangomm";
-  version= "2.46.1";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "sha256-yIUBP+YaTFEX/aOVdw1QdWNBHGPkn0o6ztTJ7+NNmXU=";
-  };
-
-  outputs = [ "out" "dev" ];
-
-  nativeBuildInputs = [ pkg-config meson ninja python3 ] ++ lib.optional stdenv.isDarwin [
-    ApplicationServices
-  ];
-  propagatedBuildInputs = [ pango glibmm_2_4 cairomm_1_0 ];
-
-  doCheck = true;
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = pname;
-      versionPolicy = "odd-unstable";
-    };
-  };
-
-  meta = with lib; {
-    description = "C++ interface to the Pango text rendering library";
-    homepage    = "https://www.pango.org/";
-    license     = with licenses; [ lgpl2 lgpl21 ];
-    maintainers = with maintainers; [ lovek323 raskin ];
-    platforms   = platforms.unix;
-
-    longDescription = ''
-      Pango is a library for laying out and rendering of text, with an
-      emphasis on internationalization.  Pango can be used anywhere
-      that text layout is needed, though most of the work on Pango so
-      far has been done in the context of the GTK widget toolkit.
-      Pango forms the core of text and font handling for GTK.
-    '';
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ff214d641b4a..04873d6e69d7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16005,10 +16005,10 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Carbon Cocoa;
   };
 
-  pangomm = callPackage ../development/libraries/pangomm {
+  pangomm = pangomm_1_4;
+  pangomm_1_4 = callPackage ../development/libraries/pangomm/1.4.nix {
     inherit (darwin.apple_sdk.frameworks) ApplicationServices;
   };
-
   pangomm_2_48 = callPackage ../development/libraries/pangomm/2.48.nix {
     inherit (darwin.apple_sdk.frameworks) ApplicationServices;
   };
