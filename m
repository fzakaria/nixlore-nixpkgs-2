From: "Carsten Burstedde" <burstedde@ins.uni-bonn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] petsc: remove unnecessary configure options
Date: Thu, 01 Jul 2021 08:17:06 +0000
Message-ID: <128856.patch.bcf9629def74@nixpkgs.nixlore.dev>
In-Reply-To: <128856@nixpkgs.nixlore.dev>
References: <128856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128856/commits/bcf9629def740946f74e56d0cf0fd1dfd6772d9a
X-GitHub-Login: cburstedde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/petsc/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/libraries/science/math/petsc/default.nix b/pkgs/development/libraries/science/math/petsc/default.nix
index 900ea76e2840..921ac859b1bd 100644
--- a/pkgs/development/libraries/science/math/petsc/default.nix
+++ b/pkgs/development/libraries/science/math/petsc/default.nix
@@ -55,9 +55,6 @@ stdenv.mkDerivation rec {
     configureFlagsArray=(
       $configureFlagsArray
       ${if !mpiSupport then ''
-        "--CC=$CC"
-        "--with-cxx=$CXX"
-        "--with-fc=$FC"
         "--with-mpi=0"
       '' else ''
         "--CC=mpicc"
