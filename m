From: "Carsten Burstedde" <burstedde@ins.uni-bonn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] petsc: simplify blas, lapack dependencies
Date: Thu, 01 Jul 2021 08:17:04 +0000
Message-ID: <128856.patch.dbf58984625c@nixpkgs.nixlore.dev>
In-Reply-To: <128856@nixpkgs.nixlore.dev>
References: <128856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128856/commits/dbf58984625ca1e2e35c40cb89cd4ee41d0fdc8a
X-GitHub-Login: cburstedde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/petsc/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/science/math/petsc/default.nix b/pkgs/development/libraries/science/math/petsc/default.nix
index 2e10df1c9670..426a4a8f9159 100644
--- a/pkgs/development/libraries/science/math/petsc/default.nix
+++ b/pkgs/development/libraries/science/math/petsc/default.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
   mpiSupport = !withp4est || p4est.mpiSupport;
   withp4est = petsc-withp4est;
 
-  nativeBuildInputs = [ python gfortran gfortran.cc.lib ];
+  nativeBuildInputs = [ python gfortran ];
   buildInputs = [ blas lapack ]
     ++ lib.optional mpiSupport mpi
     ++ lib.optional (mpiSupport && mpi.pname == "openmpi") openssh
@@ -67,8 +67,8 @@ stdenv.mkDerivation rec {
         "--with-zlib-include=${zlib.dev}/include"
         "--with-zlib-lib=-L${zlib}/lib -lz"
       '' else ""}
-      "--with-blas-lib=[${blas}/lib/libblas.so,${gfortran.cc.lib}/lib/libgfortran.a]"
-      "--with-lapack-lib=[${lapack}/lib/liblapack.so,${gfortran.cc.lib}/lib/libgfortran.a]"
+      "--with-blas=1"
+      "--with-lapack=1"
     )
   '';
 
