From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gst_all_1: fix build with X11 and GL disabled
Date: Sat, 17 Sep 2022 16:58:53 +0000
Message-ID: <191685.patch.1859955b1588@nixpkgs.nixlore.dev>
In-Reply-To: <191685@nixpkgs.nixlore.dev>
References: <191685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191685/commits/1859955b158858ce91ed16a43e5c5ff41ce91c0d
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build was depending on several implicitly propagated dependencies, and was
also missing progagations for dependencies listed in pkg-config files. Lastly,
pango doesn't have anything to do with X11 in this case, and shouldn't be
disabled with it.
---
 pkgs/development/libraries/gstreamer/base/default.nix | 6 +++++-
 pkgs/development/libraries/gstreamer/good/default.nix | 1 +
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gstreamer/base/default.nix b/pkgs/development/libraries/gstreamer/base/default.nix
index 395708c2a680..9877ac4c16c7 100644
--- a/pkgs/development/libraries/gstreamer/base/default.nix
+++ b/pkgs/development/libraries/gstreamer/base/default.nix
@@ -22,6 +22,7 @@
 , enableX11 ? stdenv.isLinux
 , libXv
 , libXext
+, xorg
 , enableWayland ? stdenv.isLinux
 , wayland
 , wayland-protocols
@@ -78,7 +79,6 @@ stdenv.mkDerivation rec {
     libpng
     libjpeg
     tremor
-    libGL
     pango
   ] ++ lib.optionals (!stdenv.isDarwin) [
     libvisual
@@ -97,6 +97,10 @@ stdenv.mkDerivation rec {
 
   propagatedBuildInputs = [
     gstreamer
+  ] ++ lib.optionals (enableX11 && enableGl) [
+    xorg.libxcb
+  ] ++ lib.optionals enableGl [
+    libGL
   ];
 
   mesonFlags = [
diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
index 1cd9eed123c5..ace366bfdc45 100644
--- a/pkgs/development/libraries/gstreamer/good/default.nix
+++ b/pkgs/development/libraries/gstreamer/good/default.nix
@@ -101,6 +101,7 @@ stdenv.mkDerivation rec {
     libXext
     libXfixes
     ncurses
+    xorg.libX11
     xorg.libXfixes
     xorg.libXdamage
     wavpack
