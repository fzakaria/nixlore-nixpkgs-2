From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update libjxl dependencies, fix static compilation
Date: Sat, 09 Jul 2022 06:57:03 +0000
Message-ID: <179102.c1179492252@nixpkgs.nixlore.dev>
In-Reply-To: <179102@nixpkgs.nixlore.dev>
References: <179102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179102#issuecomment-1179492252
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you think of this patch, instead of disabling libhwy's tests?
```diff
From f9f58d5540b91179d246f36dd674b0afd92bbdd9 Mon Sep 17 00:00:00 2001
From: Alyssa Ross <hi@alyssa.is>
Date: Sat, 9 Jul 2022 06:54:33 +0000
Subject: [PATCH nixpkgs] libhwy: fix tests when cross-compiling

It seems to need some help to find gtest when cross compiling.

(Only applies when cross-compiling to compatible architectures where
the tests are enabled, like pkgsStatic.)
---
 pkgs/development/libraries/libhwy/default.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libhwy/default.nix b/pkgs/development/libraries/libhwy/default.nix
index 7656e063822..68c7b5affa8 100644
--- a/pkgs/development/libraries/libhwy/default.nix
+++ b/pkgs/development/libraries/libhwy/default.nix
@@ -1,5 +1,13 @@
 { lib, stdenv, cmake, ninja, gtest, fetchpatch, fetchFromGitHub }:

+let
+  libExt =
+    if stdenv.hostPlatform.isStatic then
+      ".a"
+    else
+      stdenv.hostPlatform.extensions.sharedLibrary;
+in
+
 stdenv.mkDerivation rec {
   pname = "libhwy";
   version = "0.15.0";
@@ -23,8 +31,6 @@ stdenv.mkDerivation rec {

   nativeBuildInputs = [ cmake ninja ];

-  checkInputs = [ gtest ];
-
   # Required for case-insensitive filesystems ("BUILD" exists)
   dontUseCmakeBuildDir = true;

@@ -32,7 +38,12 @@ stdenv.mkDerivation rec {
     "-GNinja"
     "-DCMAKE_INSTALL_LIBDIR=lib"
     "-DCMAKE_INSTALL_INCLUDEDIR=include"
-  ] ++ lib.optional doCheck "-DHWY_SYSTEM_GTEST:BOOL=ON";
+  ] ++ lib.optionals doCheck [
+    "-DHWY_SYSTEM_GTEST:BOOL=ON"
+    "-DGTEST_INCLUDE_DIR=${lib.getDev gtest}/include"
+    "-DGTEST_LIBRARY=${lib.getLib gtest}/lib/libgtest${libExt}"
+    "-DGTEST_MAIN_LIBRARY=${lib.getLib gtest}/lib/libgtest_main${libExt}"
+  ];

   # hydra's darwin machines run into https://github.com/libjxl/libjxl/issues/408
   doCheck = !stdenv.hostPlatform.isDarwin;
--
2.35.1
```
