From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixup! llvmPackages_13.libcxx: fix darwin build
Date: Wed, 24 Nov 2021 19:18:21 +0000
Message-ID: <147289.patch.7994b1dfc0a5@nixpkgs.nixlore.dev>
In-Reply-To: <147289@nixpkgs.nixlore.dev>
References: <147289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147289/commits/7994b1dfc0a5431cbb4c052c740db8992045af8c
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/13/default.nix   |  2 +-
 .../compilers/llvm/13/libcxx/default.nix         | 16 ++++++++--------
 pkgs/top-level/all-packages.nix                  |  2 --
 3 files changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/compilers/llvm/13/default.nix b/pkgs/development/compilers/llvm/13/default.nix
index b7a1f6533579..d1c950c4aeb3 100644
--- a/pkgs/development/compilers/llvm/13/default.nix
+++ b/pkgs/development/compilers/llvm/13/default.nix
@@ -254,7 +254,7 @@ let
       cxx-headers = callPackage ./libcxx {
         inherit llvm_meta;
         stdenv = stdenv_;
-        isCxxHeaders = true;
+        headersOnly = true;
       };
     in callPackage ./libcxxabi {
       stdenv = stdenv_;
diff --git a/pkgs/development/compilers/llvm/13/libcxx/default.nix b/pkgs/development/compilers/llvm/13/libcxx/default.nix
index 87a7c86ca1c8..0ce73ed97af6 100644
--- a/pkgs/development/compilers/llvm/13/libcxx/default.nix
+++ b/pkgs/development/compilers/llvm/13/libcxx/default.nix
@@ -2,22 +2,22 @@
 , libcxxabi
 , enableShared ? !stdenv.hostPlatform.isStatic
 
-# If isCxxHeaders is true, the resulting package would only include the headers.
+# If headersOnly is true, the resulting package would only include the headers.
 # Use this to break the circular dependency between libcxx and libcxxabi.
 #
 # Some context:
 # https://reviews.llvm.org/rG1687f2bbe2e2aaa092f942d4a97d41fad43eedfb
-, isCxxHeaders ? false
+, headersOnly ? false
 }:
 
 stdenv.mkDerivation rec {
-  pname = if isCxxHeaders then "cxx-headers" else "libcxx";
+  pname = if headersOnly then "cxx-headers" else "libcxx";
   inherit version;
 
   inherit src;
   sourceRoot = "source/libcxx";
 
-  outputs = [ "out" ] ++ lib.optional (!isCxxHeaders) "dev";
+  outputs = [ "out" ] ++ lib.optional (!headersOnly) "dev";
 
   patches = [
     ./gnu-install-dirs.patch
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake python3 ]
     ++ lib.optional stdenv.isDarwin fixDarwinDylibNames;
 
-  buildInputs = lib.optionals (!isCxxHeaders) [ libcxxabi ];
+  buildInputs = lib.optionals (!headersOnly) [ libcxxabi ];
 
   cmakeFlags = [ "-DLIBCXX_CXX_ABI=libcxxabi" ]
     ++ lib.optional (stdenv.hostPlatform.isMusl || stdenv.hostPlatform.isWasi) "-DLIBCXX_HAS_MUSL_LIBC=1"
@@ -43,12 +43,12 @@ stdenv.mkDerivation rec {
       "-DLIBCXX_ENABLE_EXCEPTIONS=OFF"
     ] ++ lib.optional (!enableShared) "-DLIBCXX_ENABLE_SHARED=OFF";
 
-  buildFlags = lib.optional isCxxHeaders "generate-cxx-headers";
-  installTargets = lib.optional isCxxHeaders "install-cxx-headers";
+  buildFlags = lib.optional headersOnly "generate-cxx-headers";
+  installTargets = lib.optional headersOnly "install-cxx-headers";
 
   # At this point, cxxabi headers would be installed in the dev output, which
   # prevents moveToOutput from doing its job later in the build process.
-  postInstall = lib.optionalString (!isCxxHeaders) ''
+  postInstall = lib.optionalString (!headersOnly) ''
     mv "$dev/include/c++/v1/"* "$out/include/c++/v1/"
     pushd "$dev"
     rmdir -p include/c++/v1
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e9cbe8434ce7..6d9cf52415c9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12578,8 +12578,6 @@ with pkgs;
     targetLlvmLibraries = targetPackages.llvmPackages_13.libraries;
   } // lib.optionalAttrs (stdenv.hostPlatform.isi686 && buildPackages.stdenv.cc.isGNU) {
     stdenv = gcc7Stdenv;
-  } // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
-    stdenv = llvmPackages_11.stdenv;
   }));
 
   llvmPackages_latest = llvmPackages_13;
