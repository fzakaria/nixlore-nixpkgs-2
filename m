From: "Marvin Dostal" <maffinmaffinmaffinmaffin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] isl_x_x: parameterize version
Date: Thu, 04 Nov 2021 17:35:15 +0000
Message-ID: <144642.patch.44c8a6bf4d1f@nixpkgs.nixlore.dev>
In-Reply-To: <144642@nixpkgs.nixlore.dev>
References: <144642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144642/commits/44c8a6bf4d1fc5a349ee29be0e1868578bbec414
X-GitHub-Login: datMaffin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/isl/0.11.1.nix | 7 ++++---
 pkgs/development/libraries/isl/0.14.1.nix | 3 ++-
 pkgs/development/libraries/isl/0.17.1.nix | 3 ++-
 pkgs/development/libraries/isl/0.20.0.nix | 3 ++-
 4 files changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/isl/0.11.1.nix b/pkgs/development/libraries/isl/0.11.1.nix
index 20bedb752966..2e7e59396aaf 100644
--- a/pkgs/development/libraries/isl/0.11.1.nix
+++ b/pkgs/development/libraries/isl/0.11.1.nix
@@ -1,10 +1,11 @@
 { lib, stdenv, fetchurl, gmp }:
 
-stdenv.mkDerivation {
-  name = "isl-0.11.1"; # CLooG 0.16.3 fails to build with ISL 0.08.
+stdenv.mkDerivation rec {
+  name = "isl-${version}"; # CLooG 0.16.3 fails to build with ISL 0.08.
+  version = "0.11.1";
 
   src = fetchurl {
-    url = "https://libisl.sourceforge.io/isl-0.11.1.tar.bz2";
+    url = "https://libisl.sourceforge.io/${name}.tar.bz2";
     sha256 = "13d9cqa5rzhbjq0xf0b2dyxag7pqa72xj9dhsa03m8ccr1a4npq9";
   };
 
diff --git a/pkgs/development/libraries/isl/0.14.1.nix b/pkgs/development/libraries/isl/0.14.1.nix
index 9df5454fc9a2..c2ef58643105 100644
--- a/pkgs/development/libraries/isl/0.14.1.nix
+++ b/pkgs/development/libraries/isl/0.14.1.nix
@@ -1,7 +1,8 @@
 { lib, stdenv, fetchurl, gmp }:
 
 stdenv.mkDerivation rec {
-  name = "isl-0.14.1";
+  name = "isl-${version}";
+  version = "0.14.1";
 
   src = fetchurl {
     url = "https://libisl.sourceforge.io/${name}.tar.xz";
diff --git a/pkgs/development/libraries/isl/0.17.1.nix b/pkgs/development/libraries/isl/0.17.1.nix
index 645d9cbd0940..5e414b8db3ec 100644
--- a/pkgs/development/libraries/isl/0.17.1.nix
+++ b/pkgs/development/libraries/isl/0.17.1.nix
@@ -1,7 +1,8 @@
 { lib, stdenv, fetchurl, gmp }:
 
 stdenv.mkDerivation rec {
-  name = "isl-0.17.1";
+  name = "isl-${version}";
+  version = "0.17.1";
 
   src = fetchurl {
     url = "https://libisl.sourceforge.io/${name}.tar.xz";
diff --git a/pkgs/development/libraries/isl/0.20.0.nix b/pkgs/development/libraries/isl/0.20.0.nix
index 8ec54b99f10e..edac3928892b 100644
--- a/pkgs/development/libraries/isl/0.20.0.nix
+++ b/pkgs/development/libraries/isl/0.20.0.nix
@@ -1,7 +1,8 @@
 { lib, stdenv, fetchurl, gmp }:
 
 stdenv.mkDerivation rec {
-  name = "isl-0.20";
+  name = "isl-${version}";
+  version = "0.20";
 
   src = fetchurl {
     url = "https://libisl.sourceforge.io/${name}.tar.xz";
