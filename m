From: "Santiago Calcagno" <santicalcagno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fbpanel: fix build by adding gdk-pixbuf-xlib
Date: Mon, 05 Oct 2020 22:18:50 +0000
Message-ID: <99670.patch.9e77444b6ed2@nixpkgs.nixlore.dev>
In-Reply-To: <99670@nixpkgs.nixlore.dev>
References: <99670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99670/commits/9e77444b6ed27ca1c848d7b4aa30936e31dbe586
X-GitHub-Login: santicalcagno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 104017def05448370517cd1bced7d945f60e5d71)
---
 pkgs/applications/window-managers/fbpanel/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/window-managers/fbpanel/default.nix b/pkgs/applications/window-managers/fbpanel/default.nix
index cf45dfa86407..c44bf5f0bd88 100644
--- a/pkgs/applications/window-managers/fbpanel/default.nix
+++ b/pkgs/applications/window-managers/fbpanel/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, pkgconfig
-, libX11, libXmu, libXpm, gtk2, libpng, libjpeg, libtiff, librsvg
+, libX11, libXmu, libXpm, gtk2, libpng, libjpeg, libtiff, librsvg, gdk-pixbuf, gdk-pixbuf-xlib
 }:
 
 stdenv.mkDerivation rec {
@@ -10,10 +10,15 @@ stdenv.mkDerivation rec {
     sha256 = "e14542cc81ea06e64dd4708546f5fd3f5e01884c3e4617885c7ef22af8cf3965";
   };
   buildInputs =
-    [ pkgconfig libX11 libXmu libXpm gtk2 libpng libjpeg libtiff librsvg ];
+    [ pkgconfig libX11 libXmu libXpm gtk2 libpng libjpeg libtiff librsvg gdk-pixbuf gdk-pixbuf-xlib.dev ];
 
   preConfigure = "patchShebangs .";
 
+  postConfigure = ''
+    substituteInPlace config.mk \
+      --replace "CFLAGSX =" "CFLAGSX = -I${gdk-pixbuf-xlib.dev}/include/gdk-pixbuf-2.0"
+  '';
+
   NIX_LDFLAGS="-lX11";
 
   meta = with stdenv.lib; {
