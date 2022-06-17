From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] utsushi: wrap to add tesseract and awk to path
Date: Fri, 17 Jun 2022 12:18:39 +0000
Message-ID: <178014.patch.565fdb90865c@nixpkgs.nixlore.dev>
In-Reply-To: <178014@nixpkgs.nixlore.dev>
References: <178014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178014/commits/565fdb90865caa3f3c25b84dec1798c275ef7746
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The program calls out to it at runtime to determine if tesseract is
available.
---
 pkgs/misc/drivers/utsushi/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/drivers/utsushi/default.nix b/pkgs/misc/drivers/utsushi/default.nix
index b802431d4e0e..57c6d0a8430c 100644
--- a/pkgs/misc/drivers/utsushi/default.nix
+++ b/pkgs/misc/drivers/utsushi/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, writeScriptBin, fetchpatch, fetchFromGitLab, autoreconfHook, pkg-config
+{ lib, stdenv, writeScriptBin, fetchpatch, fetchFromGitLab, autoreconfHook, pkg-config, makeWrapper
 , autoconf-archive, libxslt, boost, gtkmm2, imagemagick, sane-backends
-, tesseract4, udev, libusb1
+, tesseract4, gawk, udev, libusb1
 , withNetworkScan ? false, utsushi-networkscan
 }:
 
@@ -45,6 +45,7 @@ in stdenv.mkDerivation rec {
     autoconf-archive
     fakegit
     libxslt
+    makeWrapper
   ];
 
   buildInputs = [
@@ -77,6 +78,11 @@ in stdenv.mkDerivation rec {
       --replace '=tesseract' '=${tesseract4}/bin/tesseract'
   '';
 
+  postFixup = ''
+    wrapProgram $out/bin/utsushi \
+      --prefix PATH : ${lib.makeBinPath [ tesseract4 gawk ]}
+  '';
+
   configureFlags = [
     "--with-boost-libdir=${boost}/lib"
     "--with-sane-confdir=${placeholder "out"}/etc/sane.d"
