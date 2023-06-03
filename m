From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python311Packages.jupyterhub: 4.0.0 -> 4.0.1
Date: Sat, 03 Jun 2023 20:43:20 +0000
Message-ID: <235828.patch.2c7244099faa@nixpkgs.nixlore.dev>
In-Reply-To: <235828@nixpkgs.nixlore.dev>
References: <235828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235828/commits/2c7244099faa0c80a36c7275c85c16075421db25
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jupyterhub/jupyterhub/blob/4.0.1/docs/source/reference/changelog.md
---
 .../python-modules/jupyterhub/default.nix     | 32 ++++++++++++-------
 1 file changed, 21 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/jupyterhub/default.nix b/pkgs/development/python-modules/jupyterhub/default.nix
index a039ca01219b..82ecc45804a5 100644
--- a/pkgs/development/python-modules/jupyterhub/default.nix
+++ b/pkgs/development/python-modules/jupyterhub/default.nix
@@ -11,11 +11,16 @@
 , fetchzip
 , importlib-metadata
 , jinja2
+, jsonschema
 , jupyter-telemetry
+, jupyterlab
+, mock
+, nbclassic
 , nodePackages
 , notebook
 , oauthlib
 , pamela
+, playwright
 , prometheus-client
 , pytest-asyncio
 , pytestCheckHook
@@ -63,14 +68,14 @@ in
 
 buildPythonPackage rec {
   pname = "jupyterhub";
-  version = "4.0.0";
+  version = "4.0.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-LKspluSafStwwLtYCpkuRCBZSD4K8YrwYaKayCsUqGc=";
+    hash = "sha256-jig/9Z5cQBZxIHfSVJ7XSs2RWjKDb+ACGGeKh4G9ft4=";
   };
 
   # Most of this only applies when building from source (e.g. js/css assets are
@@ -143,6 +148,11 @@ buildPythonPackage rec {
     beautifulsoup4
     cryptography
     notebook
+    jsonschema
+    nbclassic
+    mock
+    jupyterlab
+    playwright
     pytest-asyncio
     pytestCheckHook
     requests-mock
@@ -166,26 +176,26 @@ buildPythonPackage rec {
     # Not testing with a running instance
     # AttributeError: 'coroutine' object has no attribute 'db'
     "docs/test_docs.py"
-    "jupyterhub/tests/test_orm.py"
+    "jupyterhub/tests/browser/test_browser.py"
     "jupyterhub/tests/test_api.py"
-    "jupyterhub/tests/test_auth.py"
     "jupyterhub/tests/test_auth_expiry.py"
+    "jupyterhub/tests/test_auth.py"
     "jupyterhub/tests/test_metrics.py"
     "jupyterhub/tests/test_named_servers.py"
-    "jupyterhub/tests/selenium/test_browser.py"
-    "jupyterhub/tests/test_user.py"
+    "jupyterhub/tests/test_orm.py"
+    "jupyterhub/tests/test_pages.py"
+    "jupyterhub/tests/test_proxy.py"
+    "jupyterhub/tests/test_scopes.py"
+    "jupyterhub/tests/test_services_auth.py"
     "jupyterhub/tests/test_singleuser.py"
     "jupyterhub/tests/test_spawner.py"
-    "jupyterhub/tests/test_services_auth.py"
-    "jupyterhub/tests/test_scopes.py"
-    "jupyterhub/tests/test_proxy.py"
-    "jupyterhub/tests/test_pages.py"
+    "jupyterhub/tests/test_user.py"
   ];
 
   meta = with lib; {
     description = "Serves multiple Jupyter notebook instances";
     homepage = "https://jupyter.org/";
-    changelog = "https://github.com/jupyterhub/jupyterhub/blob/${version}/docs/source/changelog.md";
+    changelog = "https://github.com/jupyterhub/jupyterhub/blob/${version}/docs/source/reference/changelog.md";
     license = licenses.bsd3;
     maintainers = with maintainers; [ ixxie cstrahan ];
     # darwin: E   OSError: dlopen(/nix/store/43zml0mlr17r5jsagxr00xxx91hz9lky-openpam-20170430/lib/libpam.so, 6): image not found
