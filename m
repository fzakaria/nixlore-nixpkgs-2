From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ponyc: minor nitpicks
Date: Wed, 23 Sep 2020 22:20:48 +0000
Message-ID: <98598.patch.4646ca81d285@nixpkgs.nixlore.dev>
In-Reply-To: <98598@nixpkgs.nixlore.dev>
References: <98598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98598/commits/4646ca81d28531acec0b8d4ea43a2895be2aa0d5
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ponyc/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/ponyc/default.nix b/pkgs/development/compilers/ponyc/default.nix
index 496ebb6ef6d3..566fd7be311c 100644
--- a/pkgs/development/compilers/ponyc/default.nix
+++ b/pkgs/development/compilers/ponyc/default.nix
@@ -1,7 +1,7 @@
-{ stdenv, fetchFromGitHub, fetchurl, llvm, makeWrapper, pcre2, coreutils, which, libressl, libxml2, cmake, z3, substituteAll,
+{ stdenv, fetchFromGitHub, fetchurl, makeWrapper, pcre2, coreutils, which, libressl, libxml2, cmake, z3, substituteAll,
   cc ? stdenv.cc, lto ? !stdenv.isDarwin }:
 
-stdenv.mkDerivation ( rec {
+stdenv.mkDerivation (rec {
   pname = "ponyc";
   version = "0.38.1";
 
@@ -29,7 +29,6 @@ stdenv.mkDerivation ( rec {
     name = "v1.5.0.tar.gz";
   };
 
-
   buildInputs = [ makeWrapper which libxml2 cmake z3 ];
   propagatedBuildInputs = [ cc ];
 
@@ -76,8 +75,12 @@ stdenv.mkDerivation ( rec {
     make configure build_flags=-j$NIX_BUILD_CORES
   '';
 
-  makeFlags = [ "PONYC_VERSION=0.38.1" "prefix=${placeholder "out"}" ] ++ stdenv.lib.optionals stdenv.isDarwin [ "bits=64" ]
-             ++ stdenv.lib.optionals (stdenv.isDarwin && (!lto)) [ "lto=no" ];
+  makeFlags = [
+    "PONYC_VERSION=${version}"
+    "prefix=${placeholder "out"}"
+  ]
+    ++ stdenv.lib.optionals stdenv.isDarwin [ "bits=64" ]
+    ++ stdenv.lib.optionals (stdenv.isDarwin && (!lto)) [ "lto=no" ];
 
   enableParallelBuilding = true;
 
