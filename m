From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.pymilvus: 2.2.6 -> 2.2.8
Date: Fri, 28 Apr 2023 22:03:00 +0000
Message-ID: <228807.patch.b08b5486e626@nixpkgs.nixlore.dev>
In-Reply-To: <228807@nixpkgs.nixlore.dev>
References: <228807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228807/commits/b08b5486e62690bf15cc9ab03e93a018936a520b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/milvus-io/pymilvus/compare/refs/tags/v2.2.6...v2.2.8

Changelog: https://github.com/milvus-io/pymilvus/releases/tag/v2.2.8
---
 .../python-modules/pymilvus/default.nix       | 59 ++++++++++++++-----
 1 file changed, 44 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/pymilvus/default.nix b/pkgs/development/python-modules/pymilvus/default.nix
index b137a4d1796f..983cc7566df6 100644
--- a/pkgs/development/python-modules/pymilvus/default.nix
+++ b/pkgs/development/python-modules/pymilvus/default.nix
@@ -1,37 +1,66 @@
 { lib
-, stdenv
 , buildPythonPackage
-, fetchPypi
-, grpcio-tools
-, ujson
+, environs
+, fetchFromGitHub
 , grpcio
-, pandas
+, grpcio-testing
 , mmh3
+, pandas
+, pytestCheckHook
+, python
+, pythonOlder
+, pythonRelaxDepsHook
+, scikit-learn
 , setuptools-scm
+, ujson
 }:
 
 buildPythonPackage rec {
   pname = "pymilvus";
-  version = "2.2.6";
+  version = "2.2.8";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.7";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-/i3WObwoY6Ffqw+Guij6+uGbKYKET2AJ+d708efmSx0=";
+  src = fetchFromGitHub {
+    owner = "milvus-io";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    hash = "sha256-Oqwa/2UT9jyGaEEzjr/phZZStLOZ6JRj+4ck0tmP0W0=";
   };
 
   SETUPTOOLS_SCM_PRETEND_VERSION = version;
 
+  pythonRelaxDeps = [
+    "grpcio"
+  ];
+
+  nativeBuildInputs = [
+    pythonRelaxDepsHook
+    setuptools-scm
+  ];
+
   propagatedBuildInputs = [
+    environs
     grpcio
-    grpcio-tools
-    ujson
-    pandas
     mmh3
-  ] ++ lib.optionals stdenv.isLinux [
-    setuptools-scm
+    pandas
+    ujson
   ];
 
-  doCheck = false;
+  nativeCheckInputs = [
+    grpcio-testing
+    pytestCheckHook
+    scikit-learn
+  ];
+
+  pythonImportsCheck = [
+    "pymilvus"
+  ];
+
+  disabledTests = [
+    "test_get_commit"
+  ];
 
   meta = with lib; {
     description = "Python SDK for Milvus";
