From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.pyopencl: use pyproject format
Date: Sat, 03 Jun 2023 21:33:53 +0000
Message-ID: <235836.patch.063696f828b0@nixpkgs.nixlore.dev>
In-Reply-To: <235836@nixpkgs.nixlore.dev>
References: <235836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235836/commits/063696f828b053d053f3add8417b96b76a5fc98f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyopencl/default.nix       | 24 +++++++++++--------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/pyopencl/default.nix b/pkgs/development/python-modules/pyopencl/default.nix
index ed5d40843e0a..03549ea2977d 100644
--- a/pkgs/development/python-modules/pyopencl/default.nix
+++ b/pkgs/development/python-modules/pyopencl/default.nix
@@ -13,7 +13,9 @@
 , platformdirs
 , pybind11
 , pytest
+, pytestCheckHook
 , pytools
+, setuptools
 , six
 }:
 
@@ -24,7 +26,15 @@ in buildPythonPackage rec {
   pname = "pyopencl";
   version = "2023.1";
 
-  nativeCheckInputs = [ pytest ];
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-2d5gcnKRmlB6nCTD3+7q/nLAX3zWyeN7IRno7jxTqJE=";
+  };
+
+  nativeBuildInputs = [ setuptools ];
+
   buildInputs = [ opencl-headers pybind11 ] ++ os-specific-buildInputs;
 
   propagatedBuildInputs = [
@@ -38,15 +48,7 @@ in buildPythonPackage rec {
     six
   ];
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-2d5gcnKRmlB6nCTD3+7q/nLAX3zWyeN7IRno7jxTqJE=";
-  };
-
-  # py.test is not needed during runtime, so remove it from `install_requires`
-  postPatch = ''
-    substituteInPlace setup.py --replace "pytest>=2" ""
-  '';
+  nativeCheckInputs = [ pytestCheckHook ];
 
   preBuild = ''
     export HOME=$(mktemp -d)
@@ -55,6 +57,8 @@ in buildPythonPackage rec {
   # gcc: error: pygpu_language_opencl.cpp: No such file or directory
   doCheck = false;
 
+  pythonImportsCheck = [ "pyopencl" ];
+
   meta = with lib; {
     description = "Python wrapper for OpenCL";
     homepage = "https://github.com/pyopencl/pyopencl";
