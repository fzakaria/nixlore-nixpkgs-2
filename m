From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/26] TODOS
Date: Sat, 30 Jul 2022 18:58:25 +0000
Message-ID: <184023.patch.b1feb6f096a3@nixpkgs.nixlore.dev>
In-Reply-To: <184023@nixpkgs.nixlore.dev>
References: <184023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184023/commits/b1feb6f096a383d4732e01283ad46f4f4538422a
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/remote/freerdp/default.nix | 3 ++-
 pkgs/development/libraries/cogl/default.nix             | 2 +-
 pkgs/development/libraries/gmime/3.nix                  | 2 ++
 pkgs/development/libraries/gnome-menus/default.nix      | 2 +-
 pkgs/development/libraries/libdbusmenu/default.nix      | 2 +-
 pkgs/development/libraries/libgnomekbd/default.nix      | 1 +
 pkgs/development/libraries/libphonenumber/default.nix   | 2 ++
 7 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/remote/freerdp/default.nix b/pkgs/applications/networking/remote/freerdp/default.nix
index 99a81fd1a809..f45a97eebbf7 100644
--- a/pkgs/applications/networking/remote/freerdp/default.nix
+++ b/pkgs/applications/networking/remote/freerdp/default.nix
@@ -22,6 +22,7 @@
 , libxkbcommon
 , libxkbfile
 , wayland
+, wayland-scanner
 , gstreamer
 , gst-plugins-base
 , gst-plugins-good
@@ -115,7 +116,7 @@ stdenv.mkDerivation rec {
     zlib
   ] ++ lib.optional stdenv.isLinux systemd;
 
-  nativeBuildInputs = [ cmake pkg-config ];
+  nativeBuildInputs = [ cmake pkg-config wayland-scanner ];
 
   doCheck = true;
 
diff --git a/pkgs/development/libraries/cogl/default.nix b/pkgs/development/libraries/cogl/default.nix
index e58a500cf838..8790b86506b6 100644
--- a/pkgs/development/libraries/cogl/default.nix
+++ b/pkgs/development/libraries/cogl/default.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
 
   outputs = [ "out" "dev" ];
 
-  nativeBuildInputs = [ pkg-config libintl automake autoconf ];
+  nativeBuildInputs = [ pkg-config libintl automake autoconf gobject-introspection ];
 
   configureFlags = [
     "--enable-introspection"
diff --git a/pkgs/development/libraries/gmime/3.nix b/pkgs/development/libraries/gmime/3.nix
index 4ec99d2e18f3..cf34d8774779 100644
--- a/pkgs/development/libraries/gmime/3.nix
+++ b/pkgs/development/libraries/gmime/3.nix
@@ -18,6 +18,8 @@ stdenv.mkDerivation rec {
   configureFlags = [
     "--enable-introspection=yes"
     "--enable-vala=yes"
+    "--with-libiconv"
+    #"ac_cv_have_iconv_detect_h=yes"
   ];
 
   postPatch = ''
diff --git a/pkgs/development/libraries/gnome-menus/default.nix b/pkgs/development/libraries/gnome-menus/default.nix
index 0b3d6689cb0b..9bbaf068fa8e 100644
--- a/pkgs/development/libraries/gnome-menus/default.nix
+++ b/pkgs/development/libraries/gnome-menus/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
     "INTROSPECTION_TYPELIBDIR=${placeholder "out"}/lib/girepository-1.0"
   ];
 
-  nativeBuildInputs = [ pkg-config gettext ];
+  nativeBuildInputs = [ pkg-config gettext gobject-introspection ];
   buildInputs = [ glib gobject-introspection ];
 
   passthru = {
diff --git a/pkgs/development/libraries/libdbusmenu/default.nix b/pkgs/development/libraries/libdbusmenu/default.nix
index 0b5531d70c54..c2ff8c2aa511 100644
--- a/pkgs/development/libraries/libdbusmenu/default.nix
+++ b/pkgs/development/libraries/libdbusmenu/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ vala pkg-config intltool gobject-introspection ];
 
   buildInputs = [
-    glib dbus-glib json-glib
+    glib dbus-glib json-glib gobject-introspection
   ] ++ optional (gtkVersion != null) (if gtkVersion == "2" then gtk2 else gtk3);
 
   postPatch = ''
diff --git a/pkgs/development/libraries/libgnomekbd/default.nix b/pkgs/development/libraries/libgnomekbd/default.nix
index 957c21342524..0d4f2693863c 100644
--- a/pkgs/development/libraries/libgnomekbd/default.nix
+++ b/pkgs/development/libraries/libgnomekbd/default.nix
@@ -12,6 +12,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
+    glib
     file
     intltool
     pkg-config
diff --git a/pkgs/development/libraries/libphonenumber/default.nix b/pkgs/development/libraries/libphonenumber/default.nix
index b19eee6ccf88..e4aee0db8bfa 100644
--- a/pkgs/development/libraries/libphonenumber/default.nix
+++ b/pkgs/development/libraries/libphonenumber/default.nix
@@ -15,9 +15,11 @@ stdenv.mkDerivation rec {
     cmake
     gtest
     pkg-config
+    protobuf
   ];
 
   buildInputs = [
+    gtest
     boost
     protobuf
     icu
