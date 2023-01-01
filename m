From: "Andrew Morgan" <andrew@amorgan.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] runescape-launcher: Switch to openssl_1_1
Date: Sun, 01 Jan 2023 16:18:14 +0000
Message-ID: <208642.patch.04b55451e837@nixpkgs.nixlore.dev>
In-Reply-To: <208642@nixpkgs.nixlore.dev>
References: <208642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208642/commits/04b55451e8373190114df534087749ac0b61376b
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Runescape launcher requires  1.1.x versions of openssl libs (specifically
libssl.so.1.1 and libcrypto.so.1.1). The default
openssl package being v3.x.y was too new
and caused the build to fail.
---
 pkgs/games/runescape-launcher/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/runescape-launcher/default.nix b/pkgs/games/runescape-launcher/default.nix
index 75ed66c01e00..9fd89c062e46 100644
--- a/pkgs/games/runescape-launcher/default.nix
+++ b/pkgs/games/runescape-launcher/default.nix
@@ -1,6 +1,6 @@
 { stdenv, lib, buildFHSUserEnv, dpkg, glibc, gcc-unwrapped, autoPatchelfHook, fetchurl, wrapGAppsHook
 , gnome2, xorg
-, libSM, libXxf86vm, libX11, glib, pango, cairo, gtk2-x11, zlib, openssl
+, libSM, libXxf86vm, libX11, glib, pango, cairo, gtk2-x11, zlib, openssl_1_1
 , libpulseaudio
 , SDL2, xorg_sys_opengl, libGL
 }:
@@ -34,7 +34,7 @@ let
       cairo
       gtk2-x11
       zlib
-      openssl
+      openssl_1_1
     ];
 
     runtimeDependencies = [
@@ -42,7 +42,7 @@ let
       libGL
       SDL2
       xorg_sys_opengl
-      openssl
+      openssl_1_1
       zlib
     ];
 
@@ -96,7 +96,7 @@ in
     targetPkgs = pkgs: [
       runescape
       dpkg glibc gcc-unwrapped
-      libSM libXxf86vm libX11 glib pango cairo gtk2-x11 zlib openssl
+      libSM libXxf86vm libX11 glib pango cairo gtk2-x11 zlib openssl_1_1
       libpulseaudio
       xorg.libX11
       SDL2 xorg_sys_opengl libGL
