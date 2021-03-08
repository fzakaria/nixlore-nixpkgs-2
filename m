From: "Poscat" <poscat@mail.poscat.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] fcitx5-gtk: 5.0.3 -> 5.0.4
Date: Mon, 08 Mar 2021 07:44:30 +0000
Message-ID: <115386.patch.7323852cf206@nixpkgs.nixlore.dev>
In-Reply-To: <115386@nixpkgs.nixlore.dev>
References: <115386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115386/commits/7323852cf2064ae09eda6c171b1bd54374cbdb64
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/fcitx5/fcitx5-gtk.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-gtk.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-gtk.nix
index 1b76cec554d8..7f62ddc9dea6 100644
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-gtk.nix
+++ b/pkgs/tools/inputmethods/fcitx5/fcitx5-gtk.nix
@@ -7,6 +7,7 @@
 , gtk2
 , gtk3
 , gtk4
+, glib
 , pcre
 , libuuid
 , libselinux
@@ -19,23 +20,25 @@
 , dbus
 , at-spi2-core
 , libXtst
+, fmt
 , withGTK2 ? false
 }:
 
 stdenv.mkDerivation rec {
   pname = "fcitx5-gtk";
-  version = "5.0.3";
+  version = "5.0.4";
 
   src = fetchFromGitHub {
     owner = "fcitx";
     repo = "fcitx5-gtk";
     rev = version;
-    sha256 = "sha256-+BzXbZyzC3fvLqysufblk0zK9fAg5jslVdm/v3jz4B4=";
+    sha256 = "sha256-rP0L7D7VdbNSmwQhnS5tvQT4FS3qpOnuBTQQp82O5fE=";
   };
 
   cmakeFlags = [
     "-DGOBJECT_INTROSPECTION_GIRDIR=share/gir-1.0"
     "-DGOBJECT_INTROSPECTION_TYPELIBDIR=lib/girepository-1.0"
+    "-DCMAKE_CXX_STANDARD_INCLUDE_DIRECTORIES=${lib.getDev glib}/include/gio-unix-2.0"
   ] ++ lib.optional (! withGTK2) "-DENABLE_GTK2_IM_MODULE=off";
 
   buildInputs = [
@@ -55,6 +58,7 @@ stdenv.mkDerivation rec {
     dbus
     at-spi2-core
     libXtst
+    fmt
   ] ++ lib.optional withGTK2 gtk2;
 
   nativeBuildInputs = [
