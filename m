From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] webkitgtk: build MiniBrowser
Date: Mon, 07 Jun 2021 17:38:07 +0000
Message-ID: <126101.patch.e4c5363e7156@nixpkgs.nixlore.dev>
In-Reply-To: <126101@nixpkgs.nixlore.dev>
References: <126101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126101/commits/e4c5363e7156fcd73b0215bff5ea6ee00d133ac0
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/webkitgtk/default.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
index 1da871f9cca2..518a771ef2a8 100644
--- a/pkgs/development/libraries/webkitgtk/default.nix
+++ b/pkgs/development/libraries/webkitgtk/default.nix
@@ -56,7 +56,9 @@
 , xdg-dbus-proxy
 , substituteAll
 , glib
+, glib-networking
 , addOpenGLRunpath
+, wrapGAppsHook
 }:
 
 assert enableGeoLocation -> geoclue2 != null;
@@ -134,6 +136,7 @@ stdenv.mkDerivation rec {
     python3
     ruby
     glib # for gdbus-codegen
+    wrapGAppsHook # for MiniBrowser
   ] ++ lib.optionals stdenv.isLinux [
     wayland # for wayland-scanner
   ];
@@ -152,6 +155,7 @@ stdenv.mkDerivation rec {
     libgcrypt
     libidn
     libintl
+    glib-networking # for MiniBrowser
   ] ++ lib.optionals stdenv.isLinux [
     libmanette
   ] ++ [
@@ -201,10 +205,10 @@ stdenv.mkDerivation rec {
     "-DPORT=GTK"
     "-DUSE_LIBHYPHEN=OFF"
     "-DUSE_WPE_RENDERER=OFF"
+    "-DENABLE_MINIBROWSER=ON"
   ] ++ lib.optionals stdenv.isDarwin [
     "-DENABLE_GAMEPAD=OFF"
     "-DENABLE_GTKDOC=OFF"
-    "-DENABLE_MINIBROWSER=OFF"
     "-DENABLE_QUARTZ_TARGET=ON"
     "-DENABLE_VIDEO=ON"
     "-DENABLE_WEBGL=OFF"
@@ -226,8 +230,17 @@ stdenv.mkDerivation rec {
     sed 43i'#include <CommonCrypto/CommonCryptor.h>' -i Source/WTF/wtf/RandomDevice.cpp
   '';
 
+  postInstall = ''
+    mv $out/libexec/MiniBrowser $out/bin/MiniBrowser
+    gappsWrapperArgsHook # FIXME: currently runs at preFixup
+    wrapGApp $out/bin/MiniBrowser --argv0 MiniBrowser
+  '';
+
   doCheck = true;
 
+  # we only want to wrap the MiniBrowser
+  dontWrapGApps = true;
+
   requiredSystemFeatures = [ "big-parallel" ];
 
   meta = with lib; {
