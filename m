From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] clang-tools: get libc/c++ stdlib headers from $NIX_CC
Date: Tue, 18 Aug 2020 06:08:49 +0000
Message-ID: <95733.patch.d3b46332818c@nixpkgs.nixlore.dev>
In-Reply-To: <95733@nixpkgs.nixlore.dev>
References: <95733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95733/commits/d3b46332818c18b91374356c78feffd4a2bb08fa
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This way it should respect the current environment instead
of hard-coding what was used at build-time.
Also only include c++ specific headers in CPLUS_INCLUDE_PATH
as CPATH is respected for c++ as well according to clang(1).
---
 .../development/tools/clang-tools/default.nix |  3 ---
 pkgs/development/tools/clang-tools/wrapper    | 19 +++++++++++++++----
 2 files changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/clang-tools/default.nix b/pkgs/development/tools/clang-tools/default.nix
index 2e8f48901aba..39ca33cdcd78 100644
--- a/pkgs/development/tools/clang-tools/default.nix
+++ b/pkgs/development/tools/clang-tools/default.nix
@@ -13,9 +13,6 @@ in stdenv.mkDerivation {
     runHook preInstall
 
     mkdir -p $out/bin
-    export libc_includes="${stdenv.lib.getDev stdenv.cc.libc}/include"
-    export libcpp_includes="${llvmPackages.libcxx}/include/c++/v1"
-
     export clang=${clang}
     substituteAll ${./wrapper} $out/bin/clangd
     chmod +x $out/bin/clangd
diff --git a/pkgs/development/tools/clang-tools/wrapper b/pkgs/development/tools/clang-tools/wrapper
index 53c99a67f2d3..e1480c571d6d 100644
--- a/pkgs/development/tools/clang-tools/wrapper
+++ b/pkgs/development/tools/clang-tools/wrapper
@@ -1,4 +1,4 @@
-#!/bin/sh
+#!/usr/bin/env bash
 
 buildcpath() {
   local path
@@ -13,8 +13,19 @@ buildcpath() {
   echo $path
 }
 
-export CPATH=${CPATH}${CPATH:+':'}$(buildcpath ${NIX_CFLAGS_COMPILE})
-export CPATH=${CPATH}${CPATH:+':'}@libc_includes@
-export CPLUS_INCLUDE_PATH=${CPATH}${CPATH:+':'}@libcpp_includes@
+setpaths() {
+  local nix_cpath=$(buildcpath ${NIX_CFLAGS_COMPILE})
+  export CPATH=${CPATH}${CPATH:+':'}${nix_cpath}
+
+  if [[ -f "$NIX_CC/nix-support/cpath" ]]; then
+    export CPATH=${CPATH}${CPATH:+':'}$(< "$NIX_CC/nix-support/cpath")
+  fi
+
+  if [[ -f "$NIX_CC/nix-support/cxxpath" ]]; then
+    export CPLUS_INCLUDE_PATH=${CPLUS_INCLUDE_PATH}${CPLUS_INCLUDE_PATH:+':'}$(< "$NIX_CC/nix-support/cxxpath")
+  fi
+}
+
+setpaths
 
 exec -a "$0" @clang@/bin/$(basename $0) "$@"
