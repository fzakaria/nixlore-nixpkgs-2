From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <k@galkowski.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/31] lisp-modules: remove left over "..." in argument lists
Date: Tue, 28 Feb 2023 20:03:04 +0000
Message-ID: <218870.patch.c2d2e8272aca@nixpkgs.nixlore.dev>
In-Reply-To: <218870@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870/commits/c2d2e8272acad408deb0c66a7b03d67b9f602dfe
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was left over after 84eea85ad99ac2dd4c30d22dc32004888ea73b03
---
 pkgs/development/compilers/abcl/default.nix     | 2 +-
 pkgs/development/compilers/ccl/default.nix      | 2 +-
 pkgs/development/compilers/clasp/default.nix    | 2 +-
 pkgs/development/compilers/ecl/16.1.2.nix       | 2 +-
 pkgs/development/compilers/ecl/default.nix      | 2 +-
 pkgs/development/compilers/sbcl/2.x.nix         | 2 +-
 pkgs/development/interpreters/clisp/default.nix | 2 +-
 pkgs/development/interpreters/clisp/hg.nix      | 2 +-
 8 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/compilers/abcl/default.nix b/pkgs/development/compilers/abcl/default.nix
index dcc9893dc749..2ecd08426eba 100644
--- a/pkgs/development/compilers/abcl/default.nix
+++ b/pkgs/development/compilers/abcl/default.nix
@@ -1,4 +1,4 @@
-{lib, stdenv, fetchurl, ant, jre, jdk, ...}:
+{lib, stdenv, fetchurl, ant, jre, jdk}:
 stdenv.mkDerivation rec {
   pname = "abcl";
   version = "1.9.0";
diff --git a/pkgs/development/compilers/ccl/default.nix b/pkgs/development/compilers/ccl/default.nix
index 80be9a474b9e..89c6b784b458 100644
--- a/pkgs/development/compilers/ccl/default.nix
+++ b/pkgs/development/compilers/ccl/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, fetchpatch, runCommand, bootstrap_cmds, coreutils, glibc, m4, runtimeShell, ... }:
+{ lib, stdenv, fetchurl, fetchpatch, runCommand, bootstrap_cmds, coreutils, glibc, m4, runtimeShell }:
 
 let
   options = rec {
diff --git a/pkgs/development/compilers/clasp/default.nix b/pkgs/development/compilers/clasp/default.nix
index 4f6b496d2c8d..6d9ff74087d8 100644
--- a/pkgs/development/compilers/clasp/default.nix
+++ b/pkgs/development/compilers/clasp/default.nix
@@ -1,4 +1,4 @@
-{ pkgs, lib, fetchFromGitHub, llvmPackages_15, ...}:
+{ pkgs, lib, fetchFromGitHub, llvmPackages_15 }:
 
 
 let
diff --git a/pkgs/development/compilers/ecl/16.1.2.nix b/pkgs/development/compilers/ecl/16.1.2.nix
index 2cd7a739b2fa..ef00bb19d411 100644
--- a/pkgs/development/compilers/ecl/16.1.2.nix
+++ b/pkgs/development/compilers/ecl/16.1.2.nix
@@ -14,7 +14,7 @@
 , threadSupport ? false
 , useBoehmgc ? true
 , boehmgc
-, ... }:
+}:
 
 stdenv.mkDerivation rec {
   pname = "ecl";
diff --git a/pkgs/development/compilers/ecl/default.nix b/pkgs/development/compilers/ecl/default.nix
index bcab15b4ab0f..c442364d198e 100644
--- a/pkgs/development/compilers/ecl/default.nix
+++ b/pkgs/development/compilers/ecl/default.nix
@@ -15,7 +15,7 @@
 , threadSupport ? true
 , useBoehmgc ? false
 , boehmgc
-, ... }:
+}:
 
 stdenv.mkDerivation rec {
   pname = "ecl";
diff --git a/pkgs/development/compilers/sbcl/2.x.nix b/pkgs/development/compilers/sbcl/2.x.nix
index be5522ded29d..4fcccbf97041 100644
--- a/pkgs/development/compilers/sbcl/2.x.nix
+++ b/pkgs/development/compilers/sbcl/2.x.nix
@@ -10,7 +10,7 @@
 , coreCompression ? lib.versionAtLeast version "2.2.6"
 , texinfo
 , version
-, ... }:
+}:
 
 let
   versionMap = {
diff --git a/pkgs/development/interpreters/clisp/default.nix b/pkgs/development/interpreters/clisp/default.nix
index ab6d12dbe710..bdd15fd4fcc1 100644
--- a/pkgs/development/interpreters/clisp/default.nix
+++ b/pkgs/development/interpreters/clisp/default.nix
@@ -18,7 +18,7 @@
   ]
   ++ lib.optionals stdenv.isLinux [ "bindings/glibc" "zlib" "wildcard" ]
   ++ lib.optional x11Support "clx/new-clx"
-, ... }:
+}:
 
 assert x11Support -> (libX11 != null && libXau != null && libXt != null
   && libXpm != null && xorgproto != null && libXext != null);
diff --git a/pkgs/development/interpreters/clisp/hg.nix b/pkgs/development/interpreters/clisp/hg.nix
index fe8ff2b0d678..8ad72842dc78 100644
--- a/pkgs/development/interpreters/clisp/hg.nix
+++ b/pkgs/development/interpreters/clisp/hg.nix
@@ -17,7 +17,7 @@
   ]
   ++ lib.optionals stdenv.isLinux [ "bindings/glibc" "zlib" ]
   ++ lib.optional x11Support "clx/new-clx"
-, ... }:
+}:
 
 assert x11Support -> (libX11 != null && libXau != null && libXt != null
   && libXpm != null && xorgproto != null && libXext != null);
