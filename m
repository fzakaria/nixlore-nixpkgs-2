From: "stove" <stove@rivosinc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxcrypt: add libxcrypt-headers
Date: Fri, 23 Jun 2023 23:39:50 +0000
Message-ID: <239485.patch.b137d359f9ea@nixpkgs.nixlore.dev>
In-Reply-To: <239485@nixpkgs.nixlore.dev>
References: <239485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239485/commits/b137d359f9ea460f6bf8e43eb75d9bba87d78d49
X-GitHub-Login: picostove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a version of libxcrypt that will only install headers, making it
suitable for bootstrapping compiler-rt.
---
 pkgs/development/libraries/libxcrypt/default.nix | 16 ++++++++++++----
 pkgs/top-level/all-packages.nix                  |  1 +
 2 files changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/libxcrypt/default.nix b/pkgs/development/libraries/libxcrypt/default.nix
index 60e8168f7fd4..d73dbd098836 100644
--- a/pkgs/development/libraries/libxcrypt/default.nix
+++ b/pkgs/development/libraries/libxcrypt/default.nix
@@ -1,13 +1,14 @@
-{ lib, stdenv, fetchurl, perl
+{ lib, stdenv, stdenvNoCC, buildPackages, fetchurl, perl
 # Update the enabled crypt scheme ids in passthru when the enabled hashes change
 , enableHashes ? "strong"
+, headersOnly ? false
 , nixosTests
 , runCommand
 , python3
 }:
 
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libxcrypt";
+(if headersOnly then stdenvNoCC else stdenv).mkDerivation (finalAttrs: {
+  pname = "libxcrypt" + lib.optionalString headersOnly "-headers";
   version = "4.4.35";
 
   src = fetchurl {
@@ -17,6 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   outputs = [
     "out"
+  ] ++ lib.optionals (!headersOnly) [
     "man"
   ];
 
@@ -32,9 +34,15 @@ stdenv.mkDerivation (finalAttrs: {
     perl
   ];
 
+  depsBuildBuild = lib.optionals headersOnly [
+    buildPackages.stdenv.cc
+  ];
+
   enableParallelBuilding = true;
 
-  doCheck = true;
+  installTargets = lib.optional headersOnly "install-nodist_includeHEADERS";
+
+  doCheck = !headersOnly;
 
   passthru = {
     tests = {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cd667659a10c..caa0c1d318e0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22994,6 +22994,7 @@ with pkgs;
     };
   };
   libxcrypt-legacy = libxcrypt.override { enableHashes = "all"; };
+  libxcrypt-headers = libxcrypt.override { headersOnly = true; };
 
   libxdg_basedir = callPackage ../development/libraries/libxdg-basedir { };
 
