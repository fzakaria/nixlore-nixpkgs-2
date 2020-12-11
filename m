From: "S. Nordin Abouzahra" <abouzahra.9@wright.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] firefox: remove python2 dependency
Date: Fri, 11 Dec 2020 00:42:39 +0000
Message-ID: <106617.patch.dbe008a52a25@nixpkgs.nixlore.dev>
In-Reply-To: <106617@nixpkgs.nixlore.dev>
References: <106617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106617/commits/dbe008a52a25a039653f3dec295859d1566ddafc
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python 2 is no longer required to build Firefox.
---
 pkgs/applications/networking/browsers/firefox/common.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index c031b9e73267..123c3cc08a6b 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -2,7 +2,7 @@
 , src, unpackPhase ? null, patches ? []
 , extraNativeBuildInputs ? [], extraConfigureFlags ? [], extraMakeFlags ? [] }:
 
-{ lib, stdenv, pkgconfig, pango, perl, python2, python3, zip
+{ lib, stdenv, pkgconfig, pango, perl, python3, zip
 , libjpeg, zlib, dbus, dbus-glib, bzip2, xorg
 , freetype, fontconfig, file, nspr, nss, nss_3_53
 , yasm, libGLU, libGL, sqlite, unzip, makeWrapper
@@ -223,7 +223,6 @@ buildStdenv.mkDerivation ({
       nodejs
       perl
       pkgconfig
-      python2
       python3
       rust-cbindgen
       rustc
