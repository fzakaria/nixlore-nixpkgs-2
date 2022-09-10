From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] libstemmer: install and use snowball binary from buildPackages
Date: Sat, 10 Sep 2022 14:56:52 +0000
Message-ID: <190688.patch.154a55389c64@nixpkgs.nixlore.dev>
In-Reply-To: <190688@nixpkgs.nixlore.dev>
References: <190688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190688/commits/154a55389c64dd28fc7c2c1a284a2e8b6cf7ba32
X-GitHub-Login: stnert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libstemmer-aarch64-unknown-linux-gnu> ./snowball algorithms/arabic.sbl -o src_c/stem_UTF_8_arabic -eprefix arabic_UTF_8_ -r ../runtime -u
libstemmer-aarch64-unknown-linux-gnu> /nix/store/p7bpdnxqd3i5hwm92mrscf7mvxk66404-bash-5.1-p16/bin/bash: line 4: ./snowball: cannot execute binary file: Exec format error

ref https://github.com/archlinux/svntogit-packages/blob/packages/snowball/trunk/PKGBUILD

for emulator alternative

ref: https://github.com/void-linux/void-packages/blob/4976c61b3af5ce6039caf19365c9dfb536d495f9/srcpkgs/snowball/template#L16-L21
---
 pkgs/development/libraries/libstemmer/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libstemmer/default.nix b/pkgs/development/libraries/libstemmer/default.nix
index b0beafbcee26..3f66ee92a72e 100644
--- a/pkgs/development/libraries/libstemmer/default.nix
+++ b/pkgs/development/libraries/libstemmer/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, perl }:
+{ lib, stdenv, fetchFromGitHub, perl, buildPackages }:
 
 stdenv.mkDerivation rec {
   pname = "libstemmer";
@@ -15,6 +15,9 @@ stdenv.mkDerivation rec {
 
   prePatch = ''
     patchShebangs .
+  '' + lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    substituteInPlace GNUmakefile \
+      --replace './snowball' '${lib.getBin buildPackages.libstemmer}/bin/snowball'
   '';
 
   makeTarget = "libstemmer.a";
@@ -23,6 +26,7 @@ stdenv.mkDerivation rec {
     runHook preInstall
     install -Dt $out/lib libstemmer.a
     install -Dt $out/include include/libstemmer.h
+    install -Dt $out/bin {snowball,stemwords}
     runHook postInstall
   '';
 
