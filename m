From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.scikit-misc: 0.1.4 -> 0.2.0
Date: Thu, 25 May 2023 13:20:37 +0000
Message-ID: <233993.patch.0de704a27647@nixpkgs.nixlore.dev>
In-Reply-To: <233993@nixpkgs.nixlore.dev>
References: <233993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233993/commits/0de704a27647b37c26fc1b40af5e45c58d3bc172
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scikit-misc/default.nix    | 28 +++++++++++--------
 1 file changed, 17 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/scikit-misc/default.nix b/pkgs/development/python-modules/scikit-misc/default.nix
index ab37bdfd7e95..fa35fbd9ed93 100644
--- a/pkgs/development/python-modules/scikit-misc/default.nix
+++ b/pkgs/development/python-modules/scikit-misc/default.nix
@@ -3,35 +3,41 @@
 , buildPythonPackage
 , cython
 , gfortran
-, pytestCheckHook
-, numpy }:
+, git
+, meson-python
+, pkg-config
+, numpy
+, openblas
+}:
 
 buildPythonPackage rec {
   pname = "scikit-misc";
-  version = "0.1.4";
+  version = "0.2.0";
+  format = "pyproject";
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-93RqA0eBEGPh7PkSHflINXhQA5U8OLW6hPY/xQjCKRE=";
+    pname = "scikit_misc";
+    inherit version;
+    hash = "sha256-rBTdTpNeRC/DSrHFg7ZhHUYD0G9IgoqFx+A+LCxYK7w=";
   };
 
   postPatch = ''
-    substituteInPlace pytest.ini \
-      --replace "--cov --cov-report=xml" ""
+    patchShebangs .
   '';
 
   nativeBuildInputs = [
+    cython
     gfortran
+    git
+    meson-python
+    pkg-config
   ];
 
   buildInputs = [
-    cython
     numpy
+    openblas
   ];
 
-  # Tests fail because of infinite recursion error
-  doCheck = false;
-
   pythonImportsCheck = [
     "skmisc"
   ];
