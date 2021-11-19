From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] isl: fix nested callPackage
Date: Fri, 19 Nov 2021 22:47:29 +0000
Message-ID: <146693.patch.b35312f538f0@nixpkgs.nixlore.dev>
In-Reply-To: <146693@nixpkgs.nixlore.dev>
References: <146693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146693/commits/b35312f538f014b2692c5ae80b567ab632f82dbd
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

use import to remove callPackage-inside-callPackage, which breaks overriding
---
 pkgs/development/libraries/isl/0.11.1.nix  | 4 +---
 pkgs/development/libraries/isl/0.14.1.nix  | 4 +---
 pkgs/development/libraries/isl/0.17.1.nix  | 4 +---
 pkgs/development/libraries/isl/0.20.0.nix  | 4 +---
 pkgs/development/libraries/isl/0.24.0.nix  | 4 +---
 pkgs/development/libraries/isl/generic.nix | 6 ++++--
 6 files changed, 9 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/libraries/isl/0.11.1.nix b/pkgs/development/libraries/isl/0.11.1.nix
index 5986a5972cd5..e7c4b6cb390f 100644
--- a/pkgs/development/libraries/isl/0.11.1.nix
+++ b/pkgs/development/libraries/isl/0.11.1.nix
@@ -1,6 +1,4 @@
-{ callPackage }:
-
-callPackage ./generic.nix {
+import ./generic.nix {
   version = "0.11.1";
   urls = [
     "https://src.fedoraproject.org/repo/pkgs/gcc/isl-0.11.1.tar.bz2/bce1586384d8635a76d2f017fb067cd2/isl-0.11.1.tar.bz2"
diff --git a/pkgs/development/libraries/isl/0.14.1.nix b/pkgs/development/libraries/isl/0.14.1.nix
index aba0e66ff47e..1a368d2523e0 100644
--- a/pkgs/development/libraries/isl/0.14.1.nix
+++ b/pkgs/development/libraries/isl/0.14.1.nix
@@ -1,6 +1,4 @@
-{ callPackage }:
-
-callPackage ./generic.nix rec {
+import ./generic.nix rec {
   version = "0.14.1";
   urls = [
     "mirror://sourceforge/libisl/isl-${version}.tar.xz"
diff --git a/pkgs/development/libraries/isl/0.17.1.nix b/pkgs/development/libraries/isl/0.17.1.nix
index 1d4e8002f125..2e0110df786e 100644
--- a/pkgs/development/libraries/isl/0.17.1.nix
+++ b/pkgs/development/libraries/isl/0.17.1.nix
@@ -1,6 +1,4 @@
-{ callPackage }:
-
-callPackage ./generic.nix rec {
+import ./generic.nix rec {
   version = "0.17.1";
   urls = [
     "mirror://sourceforge/libisl/isl-${version}.tar.xz"
diff --git a/pkgs/development/libraries/isl/0.20.0.nix b/pkgs/development/libraries/isl/0.20.0.nix
index 414c70b38b45..d7567bebf298 100644
--- a/pkgs/development/libraries/isl/0.20.0.nix
+++ b/pkgs/development/libraries/isl/0.20.0.nix
@@ -1,6 +1,4 @@
-{ callPackage }:
-
-callPackage ./generic.nix rec {
+import ./generic.nix rec {
   version = "0.20";
   urls = [
     "mirror://sourceforge/libisl/isl-${version}.tar.xz"
diff --git a/pkgs/development/libraries/isl/0.24.0.nix b/pkgs/development/libraries/isl/0.24.0.nix
index 3f21a46830b4..3fbc9c7b3acf 100644
--- a/pkgs/development/libraries/isl/0.24.0.nix
+++ b/pkgs/development/libraries/isl/0.24.0.nix
@@ -1,6 +1,4 @@
-{ callPackage }:
-
-callPackage ./generic.nix rec {
+import ./generic.nix rec {
   version = "0.24";
   urls = [
     "mirror://sourceforge/libisl/isl-${version}.tar.xz"
diff --git a/pkgs/development/libraries/isl/generic.nix b/pkgs/development/libraries/isl/generic.nix
index bf74ab225ba4..b5240822d6fc 100644
--- a/pkgs/development/libraries/isl/generic.nix
+++ b/pkgs/development/libraries/isl/generic.nix
@@ -1,10 +1,12 @@
-{ lib, stdenv, fetchurl, gmp
-, version
+{ version
 , urls
 , sha256
 , configureFlags ? []
 }:
 
+{ lib, stdenv, fetchurl, gmp
+}:
+
 stdenv.mkDerivation rec {
   pname = "isl";
   inherit version;
