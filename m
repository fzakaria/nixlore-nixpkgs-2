From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] fixup! python3Packages.scipy: respect blas settings
Date: Fri, 05 May 2023 15:08:34 +0000
Message-ID: <230131.patch.5734bfb40e67@nixpkgs.nixlore.dev>
In-Reply-To: <230131@nixpkgs.nixlore.dev>
References: <230131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230131/commits/5734bfb40e67ce5712dfdd50780a2309fdbe37db
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scipy/default.nix          | 41 +++++++++++--------
 1 file changed, 24 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
index 1fb6eb15a944..0541769cbef1 100644
--- a/pkgs/development/python-modules/scipy/default.nix
+++ b/pkgs/development/python-modules/scipy/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchPypi
+, pypaBuildHook
 , python
 , pythonOlder
 , buildPythonPackage
@@ -26,10 +27,7 @@ assert blas.provider == numpy.blas;
 buildPythonPackage rec {
   pname = "scipy";
   version = "1.10.1";
-
-  # Required to pass -Dblas options
-  # https://github.com/scipy/scipy/issues/17244
-  format = "build";
+  format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
@@ -43,7 +41,15 @@ buildPythonPackage rec {
     ./disable-datasets-tests.patch
   ];
 
-  nativeBuildInputs = [ cython gfortran meson-python pythran pkg-config wheel ];
+  nativeBuildInputs = [
+    pypaBuildHook
+    cython
+    gfortran
+    meson-python
+    pythran
+    pkg-config
+    wheel
+  ];
 
   buildInputs = [
     blas
@@ -75,6 +81,19 @@ buildPythonPackage rec {
   #
   hardeningDisable = lib.optionals (stdenv.isAarch64 && stdenv.isDarwin) [ "stackprotector" ];
 
+  dontUsePipBuild = true;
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
+
   checkPhase = ''
     runHook preCheck
     pushd "$out"
@@ -90,18 +109,6 @@ buildPythonPackage rec {
     blas = numpy.blas;
   };
 
-  pypaBuildFlags = [
-    # Current release pins pybind11's patch version and ours is newer.
-    # Consider restoring build-time dependency check later
-    "--skip-dependency-check"
-
-    # Skip sdist
-    "--wheel"
-
-    "-Csetup-args=-Dblas=cblas"
-    "-Csetup-args=-Dlapack=lapacke"
-  ];
-
   SCIPY_USE_G77_ABI_WRAPPER = 1;
 
   meta = with lib; {
