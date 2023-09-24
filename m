From: "Pavel Sobolev" <paveloom@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mold: use system libraries where possible
Date: Sun, 24 Sep 2023 12:52:13 +0000
Message-ID: <257084.patch.3fce3b9d135b@nixpkgs.nixlore.dev>
In-Reply-To: <257084@nixpkgs.nixlore.dev>
References: <257084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257084/commits/3fce3b9d135b7ccd7672ee077bfc07f5b32fb0fb
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/mold/default.nix | 5 +++++
 pkgs/top-level/all-packages.nix         | 1 +
 2 files changed, 6 insertions(+)

diff --git a/pkgs/development/tools/mold/default.nix b/pkgs/development/tools/mold/default.nix
index 6c236fabd3f7..2cbc016a2933 100644
--- a/pkgs/development/tools/mold/default.nix
+++ b/pkgs/development/tools/mold/default.nix
@@ -6,7 +6,9 @@
 , cmake
 , mimalloc
 , ninja
+, tbb
 , zlib
+, zstd
 
 , buildPackages
 , hello
@@ -34,13 +36,16 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
+    tbb
     zlib
+    zstd
   ] ++ lib.optionals (!stdenv.isDarwin) [
     mimalloc
   ];
 
   cmakeFlags = [
     "-DMOLD_USE_SYSTEM_MIMALLOC:BOOL=ON"
+    "-DMOLD_USE_SYSTEM_TBB:BOOL=ON"
   ];
 
   env.NIX_CFLAGS_COMPILE = toString (lib.optionals stdenv.isDarwin [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b37015321bcd..76ff983a5ad4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19649,6 +19649,7 @@ with pkgs;
 
   mold = callPackage ../development/tools/mold {
     stdenv = if stdenv.isDarwin then darwin.apple_sdk_11_0.llvmPackages_13.stdenv else stdenv;
+    tbb = tbb_2021_8;
   };
 
   mold-wrapped = wrapBintoolsWith {
