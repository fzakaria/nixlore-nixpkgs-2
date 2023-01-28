From: "Rahul Butani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] llvmPackages_*.libclc: fix build on macOS
Date: Sat, 28 Jan 2023 18:42:07 +0000
Message-ID: <213202.patch.0ecb762176df@nixpkgs.nixlore.dev>
In-Reply-To: <213202@nixpkgs.nixlore.dev>
References: <213202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213202/commits/0ecb762176df580d4199f77d43fea29df16d3309
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/15/libclc/default.nix          | 15 +++++++++++----
 .../compilers/llvm/git/libclc/default.nix         | 15 +++++++++++----
 2 files changed, 22 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/compilers/llvm/15/libclc/default.nix b/pkgs/development/compilers/llvm/15/libclc/default.nix
index a589b1336ed2..a15ab985c8a0 100644
--- a/pkgs/development/compilers/llvm/15/libclc/default.nix
+++ b/pkgs/development/compilers/llvm/15/libclc/default.nix
@@ -25,11 +25,8 @@ stdenv.mkDerivation rec {
   inherit version;
 
   src = runCommand "${pname}-src-${version}" {} ''
-    mkdir -p "$out"
-    cp -r ${monorepoSrc}/cmake "$out"
     cp -r ${monorepoSrc}/${pname} "$out"
   '';
-  sourceRoot = "${src.name}/${pname}";
 
   # cmake expects all required binaries to be in the same place, so it will not be able to find clang without the patch
   postPatch = ''
@@ -45,11 +42,21 @@ stdenv.mkDerivation rec {
   strictDeps = true;
   cmakeFlags = [
     "-DCMAKE_INSTALL_INCLUDEDIR=include"
+    # the libclc build uses the `clang` we pass in to build OpenCL C files but
+    # we don't want it to use this `clang` for building C/C++ files
+    #
+    # usually the `cmake` setup hook passes in `-DCMAKE_CXX_COMPILER=$CXX` where
+    # `$CXX` is the name of the compiler (i.e. `g++`, `clang++`, etc); in cases
+    # where the stdenv is `clang` based this causes `cmake` to search `$PATH`
+    # for `clang++` and to find our unwrapped `clang` instead of the stdenv's
+    #
+    # so, we explicitly tell CMake to use the C/C++ compiler from the stdenv:
+    "-DCMAKE_C_COMPILER=${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc"
+    "-DCMAKE_CXX_COMPILER=${stdenv.cc}/bin/${stdenv.cc.targetPrefix}c++"
   ];
 
   meta = llvm_meta // {
     homepage = "http://libclc.llvm.org/";
     description = "Implementation of the library requirements of the OpenCL C programming language";
-    broken = stdenv.isDarwin;
   };
 }
diff --git a/pkgs/development/compilers/llvm/git/libclc/default.nix b/pkgs/development/compilers/llvm/git/libclc/default.nix
index a589b1336ed2..a15ab985c8a0 100644
--- a/pkgs/development/compilers/llvm/git/libclc/default.nix
+++ b/pkgs/development/compilers/llvm/git/libclc/default.nix
@@ -25,11 +25,8 @@ stdenv.mkDerivation rec {
   inherit version;
 
   src = runCommand "${pname}-src-${version}" {} ''
-    mkdir -p "$out"
-    cp -r ${monorepoSrc}/cmake "$out"
     cp -r ${monorepoSrc}/${pname} "$out"
   '';
-  sourceRoot = "${src.name}/${pname}";
 
   # cmake expects all required binaries to be in the same place, so it will not be able to find clang without the patch
   postPatch = ''
@@ -45,11 +42,21 @@ stdenv.mkDerivation rec {
   strictDeps = true;
   cmakeFlags = [
     "-DCMAKE_INSTALL_INCLUDEDIR=include"
+    # the libclc build uses the `clang` we pass in to build OpenCL C files but
+    # we don't want it to use this `clang` for building C/C++ files
+    #
+    # usually the `cmake` setup hook passes in `-DCMAKE_CXX_COMPILER=$CXX` where
+    # `$CXX` is the name of the compiler (i.e. `g++`, `clang++`, etc); in cases
+    # where the stdenv is `clang` based this causes `cmake` to search `$PATH`
+    # for `clang++` and to find our unwrapped `clang` instead of the stdenv's
+    #
+    # so, we explicitly tell CMake to use the C/C++ compiler from the stdenv:
+    "-DCMAKE_C_COMPILER=${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc"
+    "-DCMAKE_CXX_COMPILER=${stdenv.cc}/bin/${stdenv.cc.targetPrefix}c++"
   ];
 
   meta = llvm_meta // {
     homepage = "http://libclc.llvm.org/";
     description = "Implementation of the library requirements of the OpenCL C programming language";
-    broken = stdenv.isDarwin;
   };
 }
