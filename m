From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.apache-beam: 2.40.0 -> 2.41.0
Date: Fri, 30 Sep 2022 22:40:01 +0000
Message-ID: <193781.patch.f6fb3421c902@nixpkgs.nixlore.dev>
In-Reply-To: <193781@nixpkgs.nixlore.dev>
References: <193781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193781/commits/f6fb3421c90265489d00d97de96a6faf1daed74c
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/apache-beam/default.nix    | 40 ++++++++++---------
 1 file changed, 22 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/apache-beam/default.nix b/pkgs/development/python-modules/apache-beam/default.nix
index 508d6670c6d2..2016e8b01839 100644
--- a/pkgs/development/python-modules/apache-beam/default.nix
+++ b/pkgs/development/python-modules/apache-beam/default.nix
@@ -28,44 +28,50 @@
 , pytestCheckHook
 , python
 , pythonAtLeast
+, pythonRelaxDepsHook
 , python-dateutil
 , pytz
 , pyyaml
+, regex
 , requests
 , requests-mock
+, scikit-learn
 , setuptools
 , sqlalchemy
 , tenacity
 , typing-extensions
 , testcontainers
-, scikit-learn }:
+, zstandard
+}:
 
 buildPythonPackage rec {
   pname = "apache-beam";
-  version = "2.40.0";
+  version = "2.41.0";
 
   src = fetchFromGitHub {
     owner = "apache";
     repo = "beam";
     rev = "v${version}";
-    sha256 = "sha256-0S7Dj6PMSbZkEAY6ZLUpKVfe/tFxsq60TTAFj0Qhtv0=";
+    sha256 = "sha256-eI3ob5Ymyv0HmvaAaU/L0kfsKrX3B2a5ISHw3ovh/WI=";
   };
 
-  # See https://github.com/NixOS/nixpkgs/issues/156957.
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "dill>=0.3.1.1,<0.3.2" "dill" \
-      --replace "pyarrow>=0.15.1,<8.0.0" "pyarrow" \
-      --replace "numpy>=1.14.3,<1.23.0" "numpy" \
-      --replace "pymongo>=3.8.0,<4.0.0" "pymongo"
-  '';
-
   sourceRoot = "source/sdks/python";
 
+  pythonRelaxDeps = [
+    "dill"
+    "numpy"
+    "protobuf"
+    "pyarrow"
+    "pymongo"
+  ];
+
+  enableParallelBuilding = true;
+
   nativeBuildInputs = [
     cython
     grpcio-tools
     mypy-protobuf
+    pythonRelaxDepsHook
   ];
 
   propagatedBuildInputs = [
@@ -87,15 +93,11 @@ buildPythonPackage rec {
     pymongo
     python-dateutil
     pytz
+    regex
     requests
     setuptools
     typing-extensions
-  ];
-
-  enableParallelBuilding = true;
-
-  pythonImportsCheck = [
-    "apache_beam"
+    zstandard
   ];
 
   checkInputs = [
@@ -160,6 +162,8 @@ buildPythonPackage rec {
     "test_row_coder_fail_early_bad_schema"
   ];
 
+  pythonImportsCheck = [ "apache_beam" ];
+
   meta = with lib; {
     description = "Unified model for defining both batch and streaming data-parallel processing pipelines";
     homepage = "https://beam.apache.org/";
