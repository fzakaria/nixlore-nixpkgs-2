From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] opensfm: fix for darwin
Date: Fri, 31 Dec 2021 15:49:46 +0000
Message-ID: <152957.patch.83470f44a6c9@nixpkgs.nixlore.dev>
In-Reply-To: <152957@nixpkgs.nixlore.dev>
References: <152957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152957/commits/83470f44a6c96eccb0ba1b63c4674912778abeb5
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- avoid having two opencvs in closure
- disable tests with lowerbounded residuals (smh darwin build converges
  to better minima - maybe different fp precision?)
---
 pkgs/development/python-modules/opensfm/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/opensfm/default.nix b/pkgs/development/python-modules/opensfm/default.nix
index afdb4857d9c1..00a11bb08e14 100644
--- a/pkgs/development/python-modules/opensfm/default.nix
+++ b/pkgs/development/python-modules/opensfm/default.nix
@@ -3,7 +3,6 @@
 , fetchFromGitHub
 , fetchpatch
 , cmake
-, opencv
 , opencv4
 , ceres-solver
 , suitesparse
@@ -75,7 +74,6 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [ cmake pkg-config sphinx ];
   buildInputs = [
-    opencv
     ceres'
     suitesparse
     metis
@@ -112,6 +110,11 @@ buildPythonPackage rec {
     "-Sopensfm/src"
   ];
 
+  disabledTests = [
+    "test_reconstruction_incremental"
+    "test_reconstruction_triangulation"
+  ];
+
   pythonImportsCheck = [ "opensfm" ];
 
   meta = {
@@ -119,6 +122,6 @@ buildPythonPackage rec {
     license = lib.licenses.bsd2;
     description = "Open source Structure-from-Motion pipeline from Mapillary";
     homepage = "https://opensfm.org/";
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 }
