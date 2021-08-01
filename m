From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/19] gccNgPackages.lib{atomic,ssp}: Add Meta
Date: Sun, 01 Aug 2021 18:21:30 +0000
Message-ID: <132343.patch.6c23699ee3d3@nixpkgs.nixlore.dev>
In-Reply-To: <132343@nixpkgs.nixlore.dev>
References: <132343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132343/commits/6c23699ee3d328a7093e5d1183a1843efd3c21fb
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc-ng/11/libatomic/default.nix | 6 +++++-
 pkgs/development/compilers/gcc-ng/11/libssp/default.nix    | 6 +++++-
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/gcc-ng/11/libatomic/default.nix b/pkgs/development/compilers/gcc-ng/11/libatomic/default.nix
index dfd630494f2e..1d9b353b87a4 100644
--- a/pkgs/development/compilers/gcc-ng/11/libatomic/default.nix
+++ b/pkgs/development/compilers/gcc-ng/11/libatomic/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv
-, gcc_src, version
+, gcc_src, version, gcc_libs_meta
 , autoreconfHook269
 }:
 
@@ -38,4 +38,8 @@ stdenv.mkDerivation rec {
     "cross_compiling=true"
     "--disable-multilib"
   ];
+
+  meta = gcc_libs_meta // {
+    description = gcc_libs_meta.description + " - atomics support";
+  };
 }
diff --git a/pkgs/development/compilers/gcc-ng/11/libssp/default.nix b/pkgs/development/compilers/gcc-ng/11/libssp/default.nix
index 5cc16d3a2ffa..22d2327ea2cc 100644
--- a/pkgs/development/compilers/gcc-ng/11/libssp/default.nix
+++ b/pkgs/development/compilers/gcc-ng/11/libssp/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv
-, gcc_src, version
+, gcc_src, version, gcc_libs_meta
 , autoreconfHook269
 }:
 
@@ -37,4 +37,8 @@ stdenv.mkDerivation rec {
     "cross_compiling=true"
     "--disable-multilib"
   ];
+
+  meta = gcc_libs_meta // {
+    description = gcc_libs_meta.description + " - stack smashing protector support";
+  };
 }
