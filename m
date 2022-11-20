From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python310Packages.netcdf4: fix check phase
Date: Sun, 20 Nov 2022 22:17:19 +0000
Message-ID: <202098.patch.6c87f5170b8b@nixpkgs.nixlore.dev>
In-Reply-To: <202098@nixpkgs.nixlore.dev>
References: <202098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202098/commits/6c87f5170b8bb729cdde51c2d379f73c537975c9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/netcdf4/default.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/netcdf4/default.nix b/pkgs/development/python-modules/netcdf4/default.nix
index 44b2607dab8b..54e44fbb7a19 100644
--- a/pkgs/development/python-modules/netcdf4/default.nix
+++ b/pkgs/development/python-modules/netcdf4/default.nix
@@ -2,7 +2,7 @@
 , buildPythonPackage
 , fetchPypi
 , isPyPy
-, pytest
+, python
 , setuptools
 , numpy
 , zlib
@@ -26,8 +26,6 @@ buildPythonPackage rec {
     sha256 = "sha256-A4KwL/aiiEGfb/7IXexA9FH0G4dVVHFUxXXd2fD0rlM=";
   };
 
-  checkInputs = [ pytest ];
-
   nativeBuildInputs = [ setuptools cython ];
 
   propagatedBuildInputs = [
@@ -41,12 +39,10 @@ buildPythonPackage rec {
   ];
 
   checkPhase = ''
-    py.test test/tst_*.py
+    pushd test/
+    NO_NET=1 NO_CDL=1 ${python.interpreter} run_all.py
   '';
 
-  # Tests need fixing.
-  doCheck = false;
-
   # Variables used to configure the build process
   USE_NCCONFIG="0";
   HDF5_DIR = lib.getDev hdf5;
