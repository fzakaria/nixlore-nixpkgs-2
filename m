From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libAfterImage: build shared libs by default
Date: Wed, 19 May 2021 07:11:48 +0000
Message-ID: <123638.patch.0b6dcc02cd23@nixpkgs.nixlore.dev>
In-Reply-To: <123638@nixpkgs.nixlore.dev>
References: <123638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123638/commits/0b6dcc02cd23953586c6ada1d9a5e14a2f6c0c0a
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libAfterImage/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libAfterImage/default.nix b/pkgs/development/libraries/libAfterImage/default.nix
index 6096c6a67b7f..1f833321d907 100644
--- a/pkgs/development/libraries/libAfterImage/default.nix
+++ b/pkgs/development/libraries/libAfterImage/default.nix
@@ -1,4 +1,5 @@
-{ lib, stdenv, fetchurl, fetchpatch, autoreconfHook, giflib, libjpeg, libpng, zlib }:
+{ lib, stdenv, fetchurl, fetchpatch, autoreconfHook, giflib, libjpeg, libpng, zlib
+, static ? stdenv.hostPlatform.isStatic }:
 
 stdenv.mkDerivation {
   pname = "libAfterImage";
@@ -52,11 +53,16 @@ stdenv.mkDerivation {
     rm -rf {libjpeg,libpng,libungif,zlib}/
     substituteInPlace Makefile.in \
       --replace "include .depend" ""
+  '' + lib.optionalString stdenv.isDarwin ''
+    substituteInPlace Makefile.in \
+      --replace "-soname," "-install_name,$out/lib/"
   '';
 
   configureFlags = [
     "--with-gif"
     "--disable-mmx-optimization"
+    "--${if static then "enable" else "disable"}-staticlibs"
+    "--${if !static then "enable" else "disable"}-sharedlibs"
   ];
 
   meta = with lib; {
