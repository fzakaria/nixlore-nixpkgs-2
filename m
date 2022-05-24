From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.mlflow: 1.25.1 -> 1.26.0
Date: Tue, 24 May 2022 08:38:15 +0000
Message-ID: <174254.patch.046df58fe2cf@nixpkgs.nixlore.dev>
In-Reply-To: <174254@nixpkgs.nixlore.dev>
References: <174254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174254/commits/046df58fe2cf53eb6fbdd205f911d8f6e29ea111
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 00004be60ea161a1a30f3b32d33cb3d43cd88d32)
---
 .../python-modules/mlflow/default.nix         | 82 +++++++++++--------
 1 file changed, 46 insertions(+), 36 deletions(-)

diff --git a/pkgs/development/python-modules/mlflow/default.nix b/pkgs/development/python-modules/mlflow/default.nix
index 10c69b076112..088318bc2e02 100644
--- a/pkgs/development/python-modules/mlflow/default.nix
+++ b/pkgs/development/python-modules/mlflow/default.nix
@@ -1,76 +1,86 @@
-{ lib, buildPythonPackage, fetchPypi, isPy27, fetchpatch
+{ lib
 , alembic
+, buildPythonPackage
 , click
 , cloudpickle
-, requests
-, six
+, databricks-cli
+, docker
+, entrypoints
+, fetchpatch
+, fetchPypi
 , flask
+, GitPython
+, gorilla
+, gunicorn
+, importlib-metadata
 , numpy
-, scipy
+, packaging
 , pandas
-, python-dateutil
+, prometheus-flask-exporter
 , protobuf
-, GitPython
+, python-dateutil
+, pythonOlder
 , pyyaml
 , querystring_parser
+, requests
+, scipy
 , simplejson
-, docker
-, databricks-cli
-, entrypoints
-, sqlparse
+, six
 , sqlalchemy
-, gorilla
-, gunicorn
-, prometheus-flask-exporter
-, importlib-metadata
+, sqlparse
 }:
 
 buildPythonPackage rec {
   pname = "mlflow";
-  version = "1.25.1";
-  disabled = isPy27;
+  version = "1.26.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-jDePRRbWNz+VvFe2x8LcpD8mUNSc7lq2ucNFf8RvBgA=";
+    hash = "sha256-2D1glQkovCY0lN0kfxGeoLigTkkPpij13mTeou7CAw4=";
   };
 
-  # run into https://stackoverflow.com/questions/51203641/attributeerror-module-alembic-context-has-no-attribute-config
-  # also, tests use conda so can't run on NixOS without buildFHSUserEnv
-  doCheck = false;
-
   propagatedBuildInputs = [
     alembic
     click
     cloudpickle
-    requests
-    six
+    databricks-cli
+    docker
+    entrypoints
     flask
+    GitPython
+    gorilla
+    gunicorn
+    importlib-metadata
     numpy
-    scipy
+    packaging
     pandas
-    python-dateutil
+    prometheus-flask-exporter
     protobuf
-    GitPython
+    python-dateutil
     pyyaml
     querystring_parser
+    requests
+    scipy
     simplejson
-    docker
-    databricks-cli
-    entrypoints
-    sqlparse
+    six
     sqlalchemy
-    gorilla
-    gunicorn
-    prometheus-flask-exporter
-    importlib-metadata
+    sqlparse
+  ];
+
+  pythonImportsCheck = [
+    "mlflow"
   ];
 
-  pythonImportsCheck = [ "mlflow" ];
+  # run into https://stackoverflow.com/questions/51203641/attributeerror-module-alembic-context-has-no-attribute-config
+  # also, tests use conda so can't run on NixOS without buildFHSUserEnv
+  doCheck = false;
 
   meta = with lib; {
-    homepage = "https://github.com/mlflow/mlflow";
     description = "Open source platform for the machine learning lifecycle";
+    homepage = "https://github.com/mlflow/mlflow";
     license = licenses.asl20;
     maintainers = with maintainers; [ tbenst ];
   };
