From: "GRBurst" <GRBurst@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] remove obsolete dependencies
Date: Thu, 23 Sep 2021 16:38:44 +0000
Message-ID: <139193.patch.d06e35cc44db@nixpkgs.nixlore.dev>
In-Reply-To: <139193@nixpkgs.nixlore.dev>
References: <139193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139193/commits/d06e35cc44dbf904b33b0fb4d5d4456ffebf3099
X-GitHub-Login: GRBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: GRBurst <GRBurst@protonmail.com>
---
 pkgs/games/runescape3/default.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/games/runescape3/default.nix b/pkgs/games/runescape3/default.nix
index 4d1863f77be3..b6462c23d801 100644
--- a/pkgs/games/runescape3/default.nix
+++ b/pkgs/games/runescape3/default.nix
@@ -1,9 +1,8 @@
 { stdenv, lib, buildFHSUserEnv, dpkg, glibc, gcc-unwrapped, autoPatchelfHook, fetchurl, wrapGAppsHook
-  , xlibs, gnome2, xorg
-  , libSM, libXxf86vm, libX11, glib, pango, gdk_pixbuf, cairo, gtk2-x11, zlib, libcap_progs, openssl, openssl_1_0_2
+  , gnome2, xorg
+  , libSM, libXxf86vm, libX11, glib, pango, cairo, gtk2-x11, zlib, openssl
   , libpulseaudio
   , SDL2, xorg_sys_opengl, libGL
-  , xdg_utils
 }:
 let
 
@@ -35,13 +34,10 @@ let
       libX11
       glib
       pango
-      gdk_pixbuf
       cairo
       gtk2-x11
       zlib
-      libcap_progs
       openssl
-      xdg_utils
     ];
 
     runtimeDependencies = [
@@ -103,7 +99,7 @@ in
    targetPkgs = pkgs: [
      runescape
      dpkg glibc gcc-unwrapped
-     libSM libXxf86vm libX11 glib pango gdk_pixbuf cairo gtk2-x11 zlib libcap_progs openssl openssl_1_0_2
+     libSM libXxf86vm libX11 glib pango cairo gtk2-x11 zlib openssl
      libpulseaudio
      xorg.libX11
      SDL2 xorg_sys_opengl libGL
