From: "Suwon Park" <sepiabrown@naver.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blas,lapack with mkl: amend libblas, libcblas, liblapack, liblapacke for darwin
Date: Thu, 14 Apr 2022 02:45:20 +0000
Message-ID: <168575.patch.84201b6a78e3@nixpkgs.nixlore.dev>
In-Reply-To: <168575@nixpkgs.nixlore.dev>
References: <168575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168575/commits/84201b6a78e3f45bdcf74da8c8594932377a23e1
X-GitHub-Login: sepiabrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/alternatives/blas/default.nix   | 12 ++++++++++--
 pkgs/build-support/alternatives/lapack/default.nix | 12 ++++++++++--
 2 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/alternatives/blas/default.nix b/pkgs/build-support/alternatives/blas/default.nix
index 7186675a5c62..c6893d1ddad6 100644
--- a/pkgs/build-support/alternatives/blas/default.nix
+++ b/pkgs/build-support/alternatives/blas/default.nix
@@ -65,7 +65,11 @@ stdenv.mkDerivation {
   installPhase = (''
   mkdir -p $out/lib $dev/include $dev/lib/pkgconfig
 
-  libblas="${lib.getLib blasProvider'}/lib/libblas${canonicalExtension}"
+  if [ -n "${builtins.toString stdenv.hostPlatform.isDarwin}" ] && [ "${blasImplementation}" == "mkl" ]; then
+    libblas="${lib.getLib blasProvider'}/lib/libmkl_rt${canonicalExtension}"
+  else
+    libblas="${lib.getLib blasProvider'}/lib/libblas${canonicalExtension}"
+  fi
 
   if ! [ -e "$libblas" ]; then
     echo "$libblas does not exist, ${blasProvider'.name} does not provide libblas."
@@ -102,7 +106,11 @@ Libs: -L$out/lib -lblas
 Cflags: -I$dev/include
 EOF
 
-  libcblas="${lib.getLib blasProvider'}/lib/libcblas${canonicalExtension}"
+  if [ -n "${builtins.toString stdenv.hostPlatform.isDarwin}" ] && [ "${blasImplementation}" == "mkl" ]; then
+    libcblas="${lib.getLib blasProvider'}/lib/libmkl_rt${canonicalExtension}"
+  else
+    libcblas="${lib.getLib blasProvider'}/lib/libcblas${canonicalExtension}"
+  fi
 
   if ! [ -e "$libcblas" ]; then
     echo "$libcblas does not exist, ${blasProvider'.name} does not provide libcblas."
diff --git a/pkgs/build-support/alternatives/lapack/default.nix b/pkgs/build-support/alternatives/lapack/default.nix
index 80fb7be8c1e1..d6010254d0f3 100644
--- a/pkgs/build-support/alternatives/lapack/default.nix
+++ b/pkgs/build-support/alternatives/lapack/default.nix
@@ -44,7 +44,11 @@ stdenv.mkDerivation {
   installPhase = (''
   mkdir -p $out/lib $dev/include $dev/lib/pkgconfig
 
-  liblapack="${lib.getLib lapackProvider'}/lib/liblapack${canonicalExtension}"
+  if [ -n "${builtins.toString stdenv.hostPlatform.isDarwin}" ] && [ "${lapackImplementation}" == "mkl" ]; then
+    liblapack="${lib.getLib lapackProvider'}/lib/libmkl_rt${canonicalExtension}"
+  else
+    liblapack="${lib.getLib lapackProvider'}/lib/liblapack${canonicalExtension}"
+  fi
 
   if ! [ -e "$liblapack" ]; then
     echo "$liblapack does not exist, ${lapackProvider'.name} does not provide liblapack."
@@ -73,7 +77,11 @@ Cflags: -I$dev/include
 Libs: -L$out/lib -llapack
 EOF
 
-  liblapacke="${lib.getLib lapackProvider'}/lib/liblapacke${canonicalExtension}"
+  if [ -n "${builtins.toString stdenv.hostPlatform.isDarwin}" ] && [ "${lapackImplementation}" == "mkl" ]; then
+    liblapacke="${lib.getLib lapackProvider'}/lib/libmkl_rt${canonicalExtension}"
+  else
+    liblapacke="${lib.getLib lapackProvider'}/lib/liblapacke${canonicalExtension}"
+  fi
 
   if ! [ -e "$liblapacke" ]; then
     echo "$liblapacke does not exist, ${lapackProvider'.name} does not provide liblapacke."
