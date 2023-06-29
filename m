From: "Alexander Kiselyov" <aleksandr.kiselyov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] petsc: add building with hypre
Date: Thu, 29 Jun 2023 22:21:02 +0000
Message-ID: <240611.patch.016e0f889fed@nixpkgs.nixlore.dev>
In-Reply-To: <240611@nixpkgs.nixlore.dev>
References: <240611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240611/commits/016e0f889fed9173d8500e5e6362c8e686483243
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/petsc/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/science/math/petsc/default.nix b/pkgs/development/libraries/science/math/petsc/default.nix
index 6589fc0b9b64..4d33c059f33f 100644
--- a/pkgs/development/libraries/science/math/petsc/default.nix
+++ b/pkgs/development/libraries/science/math/petsc/default.nix
@@ -11,6 +11,7 @@
 , petsc-withp4est ? true
 , p4est
 , zlib                  # propagated by p4est but required by petsc
+, withHypre ? true, hypre
 }:
 
 # This version of PETSc does not support a non-MPI p4est build
@@ -68,6 +69,10 @@ stdenv.mkDerivation rec {
       ''}
       "--with-blas=1"
       "--with-lapack=1"
+      ${lib.optionalString withHypre ''
+        "--with-hypre=1"
+        "--with-hypre-dir=${hypre}"
+      ''}
     )
   '';
 
