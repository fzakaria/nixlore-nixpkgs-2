From: "Caique Figueiredo" <caiquefig95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghc: allow extra configuration flags to be sent to configure script
Date: Sun, 23 Oct 2022 00:33:49 +0000
Message-ID: <197296.patch.5e985f95faf0@nixpkgs.nixlore.dev>
In-Reply-To: <197296@nixpkgs.nixlore.dev>
References: <197296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197296/commits/5e985f95faf072b79c452a72f349ea2102d67983
X-GitHub-Login: caiquefigueiredo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be useful for when one whishes to compile GHC with the dwarf flavour.
It is currently recommended to use the --enable-dwarf-unwind flag for best
performance when it comes to unwiding support
---
 pkgs/development/compilers/ghc/8.10.7.nix | 5 ++++-
 pkgs/development/compilers/ghc/9.0.2.nix  | 5 ++++-
 pkgs/development/compilers/ghc/9.2.4.nix  | 5 ++++-
 pkgs/development/compilers/ghc/9.4.2.nix  | 5 ++++-
 4 files changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/ghc/8.10.7.nix b/pkgs/development/compilers/ghc/8.10.7.nix
index b7f027440de1..9e4459a8aa8c 100644
--- a/pkgs/development/compilers/ghc/8.10.7.nix
+++ b/pkgs/development/compilers/ghc/8.10.7.nix
@@ -41,6 +41,9 @@
   ghcFlavour ? lib.optionalString (stdenv.targetPlatform != stdenv.hostPlatform)
     (if useLLVM then "perf-cross" else "perf-cross-ncg")
 
+, # Extra flags that should be sent to ghc's ./configure script
+  extraConfigureFlags ? ""
+
 , #  Whether to build sphinx documentation.
   enableDocs ? (
     # Docs disabled for musl and cross because it's a large task to keep
@@ -320,7 +323,7 @@ stdenv.mkDerivation (rec {
     "CONF_GCC_LINKER_OPTS_STAGE2=-fuse-ld=gold"
   ] ++ lib.optionals (disableLargeAddressSpace) [
     "--disable-large-address-space"
-  ];
+  ] ++ extraConfigureFlags;
 
   # Make sure we never relax`$PATH` and hooks support for compatibility.
   strictDeps = true;
diff --git a/pkgs/development/compilers/ghc/9.0.2.nix b/pkgs/development/compilers/ghc/9.0.2.nix
index 0881b58ff717..cd2c03a4274e 100644
--- a/pkgs/development/compilers/ghc/9.0.2.nix
+++ b/pkgs/development/compilers/ghc/9.0.2.nix
@@ -44,6 +44,9 @@
   ghcFlavour ? lib.optionalString (stdenv.targetPlatform != stdenv.hostPlatform)
     (if useLLVM then "perf-cross" else "perf-cross-ncg")
 
+, # Extra flags that should be sent to ghc's ./configure script
+  extraConfigureFlags ? ""
+
 , #  Whether to build sphinx documentation.
   enableDocs ? (
     # Docs disabled for musl and cross because it's a large task to keep
@@ -302,7 +305,7 @@ stdenv.mkDerivation (rec {
     "CONF_GCC_LINKER_OPTS_STAGE2=-fuse-ld=gold"
   ] ++ lib.optionals (disableLargeAddressSpace) [
     "--disable-large-address-space"
-  ];
+  ] ++ extraConfigureFlags;
 
   # Make sure we never relax`$PATH` and hooks support for compatibility.
   strictDeps = true;
diff --git a/pkgs/development/compilers/ghc/9.2.4.nix b/pkgs/development/compilers/ghc/9.2.4.nix
index cfbc403a3891..c26942d64ee1 100644
--- a/pkgs/development/compilers/ghc/9.2.4.nix
+++ b/pkgs/development/compilers/ghc/9.2.4.nix
@@ -44,6 +44,9 @@
   ghcFlavour ? lib.optionalString (stdenv.targetPlatform != stdenv.hostPlatform)
     (if useLLVM then "perf-cross" else "perf-cross-ncg")
 
+, # Extra flags that should be sent to ghc's ./configure script
+  extraConfigureFlags ? ""
+
 , #  Whether to build sphinx documentation.
   enableDocs ? (
     # Docs disabled for musl and cross because it's a large task to keep
@@ -285,7 +288,7 @@ stdenv.mkDerivation (rec {
     "CONF_GCC_LINKER_OPTS_STAGE2=-fuse-ld=gold"
   ] ++ lib.optionals (disableLargeAddressSpace) [
     "--disable-large-address-space"
-  ];
+  ] ++ extraConfigureFlags;
 
   # Make sure we never relax`$PATH` and hooks support for compatibility.
   strictDeps = true;
diff --git a/pkgs/development/compilers/ghc/9.4.2.nix b/pkgs/development/compilers/ghc/9.4.2.nix
index a3eb18e15687..615830d09ce3 100644
--- a/pkgs/development/compilers/ghc/9.4.2.nix
+++ b/pkgs/development/compilers/ghc/9.4.2.nix
@@ -46,6 +46,9 @@
   ghcFlavour ? lib.optionalString (stdenv.targetPlatform != stdenv.hostPlatform)
     (if useLLVM then "perf-cross" else "perf-cross-ncg")
 
+, # Extra flags that should be sent to ghc's ./configure script
+  extraConfigureFlags ? ""
+
 , #  Whether to build sphinx documentation.
   enableDocs ? (
     # Docs disabled for musl and cross because it's a large task to keep
@@ -288,7 +291,7 @@ stdenv.mkDerivation (rec {
     "CONF_GCC_LINKER_OPTS_STAGE2=-fuse-ld=gold"
   ] ++ lib.optionals (disableLargeAddressSpace) [
     "--disable-large-address-space"
-  ];
+  ] ++ extraConfigureFlags;
 
   # Make sure we never relax`$PATH` and hooks support for compatibility.
   strictDeps = true;
