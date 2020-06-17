From: "Andy Tockman" <andy@tck.mn>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] feh: add enableAutoreload option
Date: Wed, 17 Jun 2020 00:52:35 +0000
Message-ID: <90652.patch.612b7f71a0af@nixpkgs.nixlore.dev>
In-Reply-To: <90652@nixpkgs.nixlore.dev>
References: <90652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90652/commits/612b7f71a0af7d665a289dfdbdfa6bcd50c2694b
X-GitHub-Login: tckmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change enables the inotify-based auto-reload feature of feh, which
causes images to be refreshed when the image file changes.
---
 pkgs/applications/graphics/feh/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/feh/default.nix b/pkgs/applications/graphics/feh/default.nix
index cecd2a3776d3..4782d9201480 100644
--- a/pkgs/applications/graphics/feh/default.nix
+++ b/pkgs/applications/graphics/feh/default.nix
@@ -1,6 +1,7 @@
 { stdenv, fetchurl, makeWrapper
 , xorg, imlib2, libjpeg, libpng
-, curl, libexif, jpegexiforient, perlPackages }:
+, curl, libexif, jpegexiforient, perlPackages
+, enableAutoreload ? true }:
 
 with stdenv.lib;
 
@@ -21,7 +22,8 @@ stdenv.mkDerivation rec {
 
   makeFlags = [
     "PREFIX=${placeholder "out"}" "exif=1"
-  ] ++ optional stdenv.isDarwin "verscmp=0";
+  ] ++ optional stdenv.isDarwin "verscmp=0"
+    ++ optional enableAutoreload "inotify=1";
 
   installTargets = [ "install" ];
   postInstall = ''
