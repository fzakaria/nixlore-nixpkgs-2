From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] m4: its a native dependency
Date: Thu, 31 Dec 2020 13:45:10 +0000
Message-ID: <108047.patch.39ef8ef78327@nixpkgs.nixlore.dev>
In-Reply-To: <108047@nixpkgs.nixlore.dev>
References: <108047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108047/commits/39ef8ef783279d645673cbe629a1aba69b29c5b5
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

m4 was propagated as non-native dependency, which meant builds requiring
it worked fine in the native case, but not when cross-compiling.
---
 pkgs/development/tools/misc/libtool/libtool2.nix | 4 ++--
 pkgs/development/tools/parsing/bison/default.nix | 4 ++--
 pkgs/development/tools/parsing/flex/2.5.35.nix   | 2 +-
 pkgs/development/tools/parsing/flex/2.6.1.nix    | 4 ++--
 pkgs/development/tools/parsing/flex/default.nix  | 2 +-
 5 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/tools/misc/libtool/libtool2.nix b/pkgs/development/tools/misc/libtool/libtool2.nix
index fbe49dc68b2a..68f382f834db 100644
--- a/pkgs/development/tools/misc/libtool/libtool2.nix
+++ b/pkgs/development/tools/misc/libtool/libtool2.nix
@@ -12,8 +12,8 @@ stdenv.mkDerivation rec {
 
   outputs = [ "out" "lib" ];
 
-  nativeBuildInputs = [ perl help2man m4 ];
-  propagatedBuildInputs = [ m4 ];
+  nativeBuildInputs = [ perl help2man ];
+  propagatedNativeBuildInputs = [ m4 ];
 
   # Don't fixup "#! /bin/sh" in Libtool, otherwise it will use the
   # "fixed" path in generated files!
diff --git a/pkgs/development/tools/parsing/bison/default.nix b/pkgs/development/tools/parsing/bison/default.nix
index aa8d8df2c1d1..8b79534aea3a 100644
--- a/pkgs/development/tools/parsing/bison/default.nix
+++ b/pkgs/development/tools/parsing/bison/default.nix
@@ -14,8 +14,8 @@ stdenv.mkDerivation rec {
     sha256 = "1qkp2rfi5njyp5c5avajab00aj74pkmkgzkvshv4p2ydkhswgazv";
   };
 
-  nativeBuildInputs = [ m4 perl ] ++ stdenv.lib.optional stdenv.isSunOS help2man;
-  propagatedBuildInputs = [ m4 ];
+  nativeBuildInputs = [ perl ] ++ stdenv.lib.optional stdenv.isSunOS help2man;
+  propagatedNativeBuildInputs = [ m4 ];
 
   doCheck = false; # fails
   doInstallCheck = false; # fails
diff --git a/pkgs/development/tools/parsing/flex/2.5.35.nix b/pkgs/development/tools/parsing/flex/2.5.35.nix
index 504e5b090497..e2d1543d8688 100644
--- a/pkgs/development/tools/parsing/flex/2.5.35.nix
+++ b/pkgs/development/tools/parsing/flex/2.5.35.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [ flex bison texinfo help2man autoreconfHook ];
 
-  propagatedBuildInputs = [ m4 ];
+  propagatedNativeBuildInputs = [ m4 ];
 
   preConfigure = stdenv.lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
     "ac_cv_func_malloc_0_nonnull=yes"
diff --git a/pkgs/development/tools/parsing/flex/2.6.1.nix b/pkgs/development/tools/parsing/flex/2.6.1.nix
index 2562b3c26134..4412a71b2589 100644
--- a/pkgs/development/tools/parsing/flex/2.6.1.nix
+++ b/pkgs/development/tools/parsing/flex/2.6.1.nix
@@ -14,9 +14,9 @@ stdenv.mkDerivation {
     substituteInPlace Makefile.in --replace "tests" " ";
   '';
 
-  buildInputs = [ bison ];
+  nativeBuildInputs = [ bison ];
 
-  propagatedBuildInputs = [ m4 ];
+  propagatedNativeBuildInputs = [ m4 ];
 
   preConfigure = stdenv.lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
     "ac_cv_func_malloc_0_nonnull=yes"
diff --git a/pkgs/development/tools/parsing/flex/default.nix b/pkgs/development/tools/parsing/flex/default.nix
index 51373f4a4fd7..246be95efde0 100644
--- a/pkgs/development/tools/parsing/flex/default.nix
+++ b/pkgs/development/tools/parsing/flex/default.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
   depsBuildBuild = [ buildPackages.stdenv.cc ];
   nativeBuildInputs = [ autoreconfHook help2man ];
   buildInputs = [ bison ];
-  propagatedBuildInputs = [ m4 ];
+  propagatedNativeBuildInputs = [ m4 ];
 
   preConfigure = stdenv.lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
     "ac_cv_func_malloc_0_nonnull=yes"
