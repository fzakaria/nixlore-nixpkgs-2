From: "Carsten Burstedde" <burstedde@ins.uni-bonn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] petsc: do not build with p4est on aarch64
Date: Thu, 01 Jul 2021 08:17:08 +0000
Message-ID: <128856.patch.87da2a041474@nixpkgs.nixlore.dev>
In-Reply-To: <128856@nixpkgs.nixlore.dev>
References: <128856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128856/commits/87da2a041474a275c1ed6838916a700cd045df05
X-GitHub-Login: cburstedde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/petsc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/petsc/default.nix b/pkgs/development/libraries/science/math/petsc/default.nix
index 921ac859b1bd..87689ddb827c 100644
--- a/pkgs/development/libraries/science/math/petsc/default.nix
+++ b/pkgs/development/libraries/science/math/petsc/default.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
   };
 
   mpiSupport = !withp4est || p4est.mpiSupport;
-  withp4est = petsc-withp4est;
+  withp4est = !stdenv.isAarch64 && petsc-withp4est;
 
   nativeBuildInputs = [ python gfortran ];
   buildInputs = [ blas lapack ]
