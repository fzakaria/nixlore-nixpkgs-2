From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cmtk: enable some compile options
Date: Fri, 09 Jun 2023 08:36:46 +0000
Message-ID: <236810.patch.7014b723d94b@nixpkgs.nixlore.dev>
In-Reply-To: <236810@nixpkgs.nixlore.dev>
References: <236810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236810/commits/7014b723d94b1814ccbd49c84e8bd6898acf5610
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- use system zlib
- enabled bzip2
- enabled fftw
- enabled openmp for clang

- still disabled Grand Central Dispatch for linux because of build failure
- still disabled CUDA because of build failure
- still disabled mxml because of build failure
- still disabled lzma because of lack of lzmadec.h
- still disabled dcmtk because of build failure
---
 .../science/biology/cmtk/default.nix           | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/biology/cmtk/default.nix b/pkgs/applications/science/biology/cmtk/default.nix
index 7271d7389e04..b479d65b788d 100644
--- a/pkgs/applications/science/biology/cmtk/default.nix
+++ b/pkgs/applications/science/biology/cmtk/default.nix
@@ -1,4 +1,12 @@
-{ lib, stdenv, fetchurl, cmake }:
+{ lib
+, stdenv
+, bzip2
+, cmake
+, fetchurl
+, fftw
+, llvmPackages
+, zlib
+}:
 
 stdenv.mkDerivation rec {
   pname = "cmtk";
@@ -12,6 +20,14 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
+  buildInputs = [
+    bzip2
+    fftw
+    zlib
+  ] ++ lib.optionals stdenv.cc.isClang [
+    llvmPackages.openmp
+  ];
+
   env.NIX_CFLAGS_COMPILE = toString [
     (lib.optionalString stdenv.cc.isGNU "-std=c++11")
     (lib.optionalString stdenv.cc.isClang "-Wno-error=c++11-narrowing")
