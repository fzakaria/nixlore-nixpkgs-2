From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.scipy: respect blas settings
Date: Fri, 05 May 2023 15:08:32 +0000
Message-ID: <230131.patch.6af7b92d8078@nixpkgs.nixlore.dev>
In-Reply-To: <230131@nixpkgs.nixlore.dev>
References: <230131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230131/commits/6af7b92d807811b779815826e5ab17c6baf275d9
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scipy/default.nix          | 24 ++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
index 1090e724a7fd..1fb6eb15a944 100644
--- a/pkgs/development/python-modules/scipy/default.nix
+++ b/pkgs/development/python-modules/scipy/default.nix
@@ -4,6 +4,8 @@
 , python
 , pythonOlder
 , buildPythonPackage
+, blas
+, lapack
 , cython
 , gfortran
 , meson-python
@@ -19,10 +21,15 @@
 , libxcrypt
 }:
 
+assert blas.provider == numpy.blas;
+
 buildPythonPackage rec {
   pname = "scipy";
   version = "1.10.1";
-  format = "pyproject";
+
+  # Required to pass -Dblas options
+  # https://github.com/scipy/scipy/issues/17244
+  format = "build";
 
   src = fetchPypi {
     inherit pname version;
@@ -39,7 +46,8 @@ buildPythonPackage rec {
   nativeBuildInputs = [ cython gfortran meson-python pythran pkg-config wheel ];
 
   buildInputs = [
-    numpy.blas
+    blas
+    lapack
     pybind11
     pooch
   ] ++ lib.optionals (pythonOlder "3.9") [
@@ -82,7 +90,17 @@ buildPythonPackage rec {
     blas = numpy.blas;
   };
 
-  setupPyBuildFlags = [ "--fcompiler='gnu95'" ];
+  pypaBuildFlags = [
+    # Current release pins pybind11's patch version and ours is newer.
+    # Consider restoring build-time dependency check later
+    "--skip-dependency-check"
+
+    # Skip sdist
+    "--wheel"
+
+    "-Csetup-args=-Dblas=cblas"
+    "-Csetup-args=-Dlapack=lapacke"
+  ];
 
   SCIPY_USE_G77_ABI_WRAPPER = 1;
 
