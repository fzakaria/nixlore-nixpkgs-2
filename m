From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] isl: remove dead homepages
Date: Fri, 19 Nov 2021 22:47:27 +0000
Message-ID: <146693.patch.d4da0ddbb2bc@nixpkgs.nixlore.dev>
In-Reply-To: <146693@nixpkgs.nixlore.dev>
References: <146693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146693/commits/d4da0ddbb2bcde493b213260be49b15550f76286
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/isl/0.11.1.nix  | 1 -
 pkgs/development/libraries/isl/0.14.1.nix  | 1 -
 pkgs/development/libraries/isl/0.17.1.nix  | 1 -
 pkgs/development/libraries/isl/0.20.0.nix  | 1 -
 pkgs/development/libraries/isl/0.24.0.nix  | 1 -
 pkgs/development/libraries/isl/generic.nix | 4 ++--
 6 files changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/isl/0.11.1.nix b/pkgs/development/libraries/isl/0.11.1.nix
index 7df8dd6f934e..5986a5972cd5 100644
--- a/pkgs/development/libraries/isl/0.11.1.nix
+++ b/pkgs/development/libraries/isl/0.11.1.nix
@@ -6,5 +6,4 @@ callPackage ./generic.nix {
     "https://src.fedoraproject.org/repo/pkgs/gcc/isl-0.11.1.tar.bz2/bce1586384d8635a76d2f017fb067cd2/isl-0.11.1.tar.bz2"
   ];
   sha256 = "13d9cqa5rzhbjq0xf0b2dyxag7pqa72xj9dhsa03m8ccr1a4npq9";
-  homepage = "https://www.kotnet.org/~skimo/isl/";
 }
diff --git a/pkgs/development/libraries/isl/0.14.1.nix b/pkgs/development/libraries/isl/0.14.1.nix
index dc8f3d90a5cd..aba0e66ff47e 100644
--- a/pkgs/development/libraries/isl/0.14.1.nix
+++ b/pkgs/development/libraries/isl/0.14.1.nix
@@ -7,5 +7,4 @@ callPackage ./generic.nix rec {
     "https://libisl.sourceforge.io/isl-${version}.tar.xz"
   ];
   sha256 = "0xa6xagah5rywkywn19rzvbvhfvkmylhcxr6z9z7bz29cpiwk0l8";
-  homepage = "https://www.kotnet.org/~skimo/isl/";
 }
diff --git a/pkgs/development/libraries/isl/0.17.1.nix b/pkgs/development/libraries/isl/0.17.1.nix
index 09c8ac35f073..1d4e8002f125 100644
--- a/pkgs/development/libraries/isl/0.17.1.nix
+++ b/pkgs/development/libraries/isl/0.17.1.nix
@@ -7,5 +7,4 @@ callPackage ./generic.nix rec {
     "https://libisl.sourceforge.io/isl-${version}.tar.xz"
   ];
   sha256 = "be152e5c816b477594f4c6194b5666d8129f3a27702756ae9ff60346a8731647";
-  homepage = "https://www.kotnet.org/~skimo/isl/";
 }
diff --git a/pkgs/development/libraries/isl/0.20.0.nix b/pkgs/development/libraries/isl/0.20.0.nix
index 2b1017a946e0..a18f831477a3 100644
--- a/pkgs/development/libraries/isl/0.20.0.nix
+++ b/pkgs/development/libraries/isl/0.20.0.nix
@@ -7,7 +7,6 @@ callPackage ./generic.nix rec {
     "https://libisl.sourceforge.io/isl-${version}.tar.xz"
   ];
   sha256 = "1akpgq0rbqbah5517blg2zlnfvjxfcl9cjrfc75nbcx5p2gnlnd5";
-  homepage = "http://isl.gforge.inria.fr/";
 } // {
   configureFlags = [
     "--with-gcc-arch=generic" # don't guess -march=/mtune=
diff --git a/pkgs/development/libraries/isl/0.24.0.nix b/pkgs/development/libraries/isl/0.24.0.nix
index 3a9e293d1607..156f7768bb5d 100644
--- a/pkgs/development/libraries/isl/0.24.0.nix
+++ b/pkgs/development/libraries/isl/0.24.0.nix
@@ -7,7 +7,6 @@ callPackage ./generic.nix rec {
     "https://libisl.sourceforge.io/isl-${version}.tar.xz"
   ];
   sha256 = "1ak1gq0rbqbah5517blg2zlnfvjxfcl9cjrfc75nbcx5p2gnlnd5";
-  homepage = "https://sourceforge.net/projects/libisl/";
 } // {
   configureFlags = [
     "--with-gcc-arch=generic" # don't guess -march=/mtune=
diff --git a/pkgs/development/libraries/isl/generic.nix b/pkgs/development/libraries/isl/generic.nix
index edca01288e0f..1e5e56ab0520 100644
--- a/pkgs/development/libraries/isl/generic.nix
+++ b/pkgs/development/libraries/isl/generic.nix
@@ -2,7 +2,7 @@
 , version
 , urls
 , sha256
-, homepage }:
+}:
 
 stdenv.mkDerivation rec {
   pname = "isl";
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   meta = {
-    inherit homepage;
+    homepage = "https://libisl.sourceforge.io/";
     license = lib.licenses.lgpl21;
     description = "A library for manipulating sets and relations of integer points bounded by linear constraints";
     platforms = lib.platforms.all;
