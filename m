From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] enlightenment.efl: enable wayland client support
Date: Sun, 04 Oct 2020 13:51:14 +0000
Message-ID: <99556.patch.c98d83b15ca2@nixpkgs.nixlore.dev>
In-Reply-To: <99556@nixpkgs.nixlore.dev>
References: <99556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99556/commits/c98d83b15ca2aa9baae86653d98d8cb14dceac5b
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/enlightenment/efl/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/enlightenment/efl/default.nix b/pkgs/desktops/enlightenment/efl/default.nix
index 11b1c1eace46..0ba607524ab4 100644
--- a/pkgs/desktops/enlightenment/efl/default.nix
+++ b/pkgs/desktops/enlightenment/efl/default.nix
@@ -47,6 +47,8 @@
 , systemd
 , udev
 , utillinux
+, wayland
+, wayland-protocols
 , writeText
 , xorg
 , zlib
@@ -89,6 +91,7 @@ stdenv.mkDerivation rec {
     openssl
     systemd
     udev
+    wayland-protocols
     xorg.libX11
     xorg.libXcursor
     xorg.xorgproto
@@ -123,6 +126,7 @@ stdenv.mkDerivation rec {
     openjpeg
     poppler
     utillinux
+    wayland
     xorg.libXScrnSaver
     xorg.libXcomposite
     xorg.libXdamage
@@ -141,7 +145,6 @@ stdenv.mkDerivation rec {
   mesonFlags = [
     "--buildtype=release"
     "-D build-tests=false" # disable build tests, which are not working
-    "-D drm=true"
     "-D ecore-imf-loaders-disabler=ibus,scim" # ibus is disabled by default, scim is not availabe in nixpkgs
     "-D embedded-lz4=false"
     "-D fb=true"
@@ -149,6 +152,9 @@ stdenv.mkDerivation rec {
     "-D sdl=true"
     "-D elua=true"
     "-D bindings=lua,cxx"
+    # for wayland client support
+    "-D wl=true"
+    "-D drm=true"
   ];
 
   patches = [
