From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] qemacs: fix cross-compilation
Date: Sat, 07 Jan 2023 04:52:49 +0000
Message-ID: <209417.patch.3d9b72aa920f@nixpkgs.nixlore.dev>
In-Reply-To: <209417@nixpkgs.nixlore.dev>
References: <209417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209417/commits/3d9b72aa920f4cf2f75790dd4c8d45641f408ad2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also adds enableX11 parameter.
---
 pkgs/applications/editors/qemacs/default.nix | 41 +++++++++++++++++++-
 1 file changed, 39 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/qemacs/default.nix b/pkgs/applications/editors/qemacs/default.nix
index 9fc91fbe1977..af04342b6d09 100644
--- a/pkgs/applications/editors/qemacs/default.nix
+++ b/pkgs/applications/editors/qemacs/default.nix
@@ -1,4 +1,10 @@
-{ fetchurl, lib, stdenv, libX11, libXext, libXv, libpng }:
+{ lib
+, stdenv
+, fetchurl
+, buildPackages
+, enableX11 ? true
+, libX11, libXext, libXv, libpng
+}:
 
 stdenv.mkDerivation rec {
   pname = "qemacs";
@@ -9,12 +15,43 @@ stdenv.mkDerivation rec {
     sha256 = "156z4wpj49i6j388yjird5qvrph7hz0grb4r44l4jf3q8imadyrg";
   };
 
-  buildInputs = [ libpng libX11 libXext libXv ];
+  configurePlatforms = [ ];  # bespoke, non-autotools configure script
+
+  postPatch = lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    substituteInPlace Makefile --replace \
+      './fbftoqe $(FONTS) > $@' \
+      '${buildPackages.qemacs}/bin/fbftoqe $(FONTS) > $@'
+  '' + ''
+    substituteInPlace Makefile --replace \
+      '$(HOST_CC) $(LDFLAGS) -o $@ html2png.o $(OBJS)' \
+      '$(CC) $(LDFLAGS) -o $@ html2png.o $(OBJS)'
+    substituteInPlace Makefile --replace \
+      'install -m 755 -s' \
+      'install -m 755 -s --strip-program=${stdenv.cc.targetPrefix}strip'
+  '';
+
+  buildInputs = lib.optionals enableX11 [ libpng libX11 libXext libXv ];
+
+  configureFlags = [
+    "--cross-prefix=${stdenv.cc.targetPrefix}"
+    "--extra-cflags=-Ilibqhtml"
+  ] ++ lib.optionals (!enableX11) [
+    "--disable-x11"
+  ];
+
+  makeFlags = [
+    "HOST_CC=${buildPackages.stdenv.cc}/bin/cc"
+    "STRIP=${stdenv.cc.targetPrefix}strip"
+  ];
 
   preInstall = ''
     mkdir -p $out/bin $out/man
   '';
 
+  postInstall = ''
+    install -Dt $out/bin fbftoqe
+  '';
+
   meta = with lib; {
     homepage = "https://bellard.org/qemacs/";
     description = "Very small but powerful UNIX editor";
