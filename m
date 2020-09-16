From: "timput" <tim@timput.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openmvs: 939033c5 -> 1.1 and fix build
Date: Wed, 16 Sep 2020 21:53:23 +0000
Message-ID: <98134.patch.83277153c151@nixpkgs.nixlore.dev>
In-Reply-To: <98134@nixpkgs.nixlore.dev>
References: <98134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98134/commits/83277153c1512a89dcf8d2f7b0176cc73f47c8c0
X-GitHub-Login: TimPut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/misc/openmvs/default.nix          | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/science/misc/openmvs/default.nix b/pkgs/applications/science/misc/openmvs/default.nix
index efdd86f0ab2d..4a277fd58989 100644
--- a/pkgs/applications/science/misc/openmvs/default.nix
+++ b/pkgs/applications/science/misc/openmvs/default.nix
@@ -1,18 +1,17 @@
 { stdenv, fetchFromGitHub, pkgconfig, cmake
-, eigen, opencv, ceres-solver, cgal, boost, vcg
+, eigen, opencv, ceres-solver, cgal_5, boost, vcg
 , gmp, mpfr, glog, gflags, libjpeg_turbo }:
 
 stdenv.mkDerivation {
-  name = "openmvs-unstable-2018-05-26";
-
+  name = "openmvs";
   src = fetchFromGitHub {
     owner = "cdcseacave";
     repo = "openmvs";
-    rev = "939033c55b50478339084431aac2c2318041afad";
-    sha256 = "12dgkwwfdp24581y3i41gsd1k9hq0aw917q0ja5s0if4qbmc8pni";
+    rev = "v1.1.1";
+    sha256 = "15xx1z9hp7cj2m6czqcr75fhgjj0cvzq25g9kzx4c3dm44vz2l67";
   };
 
-  buildInputs = [ eigen opencv ceres-solver cgal boost vcg gmp mpfr glog gflags libjpeg_turbo ];
+  buildInputs = [ eigen opencv ceres-solver cgal_5 boost vcg gmp mpfr glog gflags libjpeg_turbo ];
 
   nativeBuildInputs = [ cmake pkgconfig ];
 
@@ -20,11 +19,11 @@ stdenv.mkDerivation {
     cmakeFlagsArray=(
       $cmakeFlagsArray
       "-DCMAKE_CXX_FLAGS=-std=c++11"
-      "-DBUILD_SHARED_LIBS=ON"
+      "-DBUILD_SHARED_LIBS=OFF"
       "-DBUILD_STATIC_RUNTIME=ON"
       "-DINSTALL_BIN_DIR=$out/bin"
       "-DVCG_DIR=${vcg}"
-      "-DCGAL_ROOT=${cgal}/lib/cmake/CGAL"
+      "-DCGAL_ROOT=${cgal_5}/lib/cmake/CGAL"
       "-DCERES_DIR=${ceres-solver}/lib/cmake/Ceres/"
     )
   '';
@@ -57,8 +56,6 @@ stdenv.mkDerivation {
     homepage = "http://cdcseacave.github.io/openMVS/";
     license = licenses.agpl3;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ mdaiter ];
-    # 20190414-174115: CMake cannot find CGAL which is passed as build input
-    broken = true;
+    maintainers = with maintainers; [ mdaiter timput ];
   };
 }
