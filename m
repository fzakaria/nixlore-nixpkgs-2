From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] dino: build with libsoup3
Date: Sun, 13 Nov 2022 14:25:24 +0000
Message-ID: <201036.patch.799c9375cca2@nixpkgs.nixlore.dev>
In-Reply-To: <201036@nixpkgs.nixlore.dev>
References: <201036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201036/commits/799c9375cca2791cce782fb51cfd04f96c9fb8c4
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/dino/default.nix        | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/dino/default.nix b/pkgs/applications/networking/instant-messengers/dino/default.nix
index 72e546286bf5..376ead0afd88 100644
--- a/pkgs/applications/networking/instant-messengers/dino/default.nix
+++ b/pkgs/applications/networking/instant-messengers/dino/default.nix
@@ -2,7 +2,7 @@
 , vala, cmake, ninja, wrapGAppsHook, pkg-config, gettext
 , gobject-introspection, gnome, glib, gdk-pixbuf, gtk3, glib-networking
 , xorg, libXdmcp, libxkbcommon
-, libnotify, libsoup, libgee
+, libnotify, libsoup_3, libgee
 , librsvg, libsignal-protocol-c
 , libgcrypt
 , libepoxy
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
     libnotify
     gpgme
     libgcrypt
-    libsoup
+    libsoup_3
     pcre
     libepoxy
     at-spi2-core
@@ -64,7 +64,7 @@ stdenv.mkDerivation rec {
     gnutls
     gstreamer
     gst-plugins-base
-    gst-plugins-good
+    (gst-plugins-good.override { libsoup = libsoup_3; })
     webrtc-audio-processing
   ] ++ lib.optionals (!stdenv.isDarwin) [
     xorg.libxcb
@@ -73,7 +73,7 @@ stdenv.mkDerivation rec {
     libxkbcommon
   ];
 
-  cmakeFlags = ["-DBUILD_TESTS=yes"];
+  cmakeFlags = ["-DBUILD_TESTS=yes" "-DUSE_SOUP3=yes"];
 
   doCheck = true;
   checkPhase = ''
