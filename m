From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] llvm: enable build-id when linking libLLVM shared libs
Date: Mon, 27 Jul 2020 02:53:48 +0000
Message-ID: <93946.patch.48d248e34526@nixpkgs.nixlore.dev>
In-Reply-To: <93946@nixpkgs.nixlore.dev>
References: <93946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93946/commits/48d248e345261cd46b42530945f8235327d9a5d5
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is used by mesa drivers as a cache key.  llvmPackages_9 is
currently used by mesa in nixpkgs, so we just enable it there and in
llvmPackages_10 so it doesn't get lost in future versions.
---
 pkgs/development/compilers/llvm/10/llvm.nix | 3 +++
 pkgs/development/compilers/llvm/9/llvm.nix  | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/pkgs/development/compilers/llvm/10/llvm.nix b/pkgs/development/compilers/llvm/10/llvm.nix
index dd0728b40c94..d98b2dbba460 100644
--- a/pkgs/development/compilers/llvm/10/llvm.nix
+++ b/pkgs/development/compilers/llvm/10/llvm.nix
@@ -100,6 +100,9 @@ in stdenv.mkDerivation (rec {
     ln -sv $PWD/lib $out
   '';
 
+  # mesa drivers use the build-id as a cache key
+  LDFLAGS = optionalString enableSharedLibraries "-Wl,--build-id=sha1";
+
   cmakeFlags = with stdenv; [
     "-DCMAKE_BUILD_TYPE=${if debugVersion then "Debug" else "Release"}"
     "-DLLVM_INSTALL_UTILS=ON"  # Needed by rustc
diff --git a/pkgs/development/compilers/llvm/9/llvm.nix b/pkgs/development/compilers/llvm/9/llvm.nix
index 013e5bb36b94..6dfa7a84225b 100644
--- a/pkgs/development/compilers/llvm/9/llvm.nix
+++ b/pkgs/development/compilers/llvm/9/llvm.nix
@@ -103,6 +103,9 @@ in stdenv.mkDerivation (rec {
     ln -sv $PWD/lib $out
   '';
 
+  # mesa drivers use the build-id as a cache key
+  LDFLAGS = optionalString enableSharedLibraries "-Wl,--build-id=sha1";
+
   cmakeFlags = with stdenv; [
     "-DCMAKE_BUILD_TYPE=${if debugVersion then "Debug" else "Release"}"
     "-DLLVM_INSTALL_UTILS=ON"  # Needed by rustc
