From: "Alexandre Iooss" <erdnaxe@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.openapi-core: 0.14.2 -> 0.15.0
Date: Mon, 03 Oct 2022 15:06:30 +0000
Message-ID: <194236.patch.67da50157b69@nixpkgs.nixlore.dev>
In-Reply-To: <194236@nixpkgs.nixlore.dev>
References: <194236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194236/commits/67da50157b695be652380d620d38c347741c9f4b
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/openapi-core/default.nix   | 58 +++++++++----------
 1 file changed, 27 insertions(+), 31 deletions(-)

diff --git a/pkgs/development/python-modules/openapi-core/default.nix b/pkgs/development/python-modules/openapi-core/default.nix
index 32989e7f9ce5..855fba3e3b5b 100644
--- a/pkgs/development/python-modules/openapi-core/default.nix
+++ b/pkgs/development/python-modules/openapi-core/default.nix
@@ -1,32 +1,31 @@
 { lib
-, attrs
 , buildPythonPackage
-, dictpath
 , django
 , djangorestframework
 , falcon
 , fetchFromGitHub
+, fetchpatch
 , flask
 , isodate
-, lazy-object-proxy
-, mock
+, jsonschema-spec
 , more-itertools
 , openapi-schema-validator
 , openapi-spec-validator
 , parse
+, pathable
+, poetry-core
 , pytestCheckHook
 , pythonOlder
 , responses
-, six
+, typing-extensions
 , webob
 , werkzeug
-, python
 }:
 
 buildPythonPackage rec {
   pname = "openapi-core";
-  version = "0.14.2";
-  format = "setuptools";
+  version = "0.15.0";
+  format = "pyproject";
 
   disabled = pythonOlder "3.7";
 
@@ -34,24 +33,38 @@ buildPythonPackage rec {
     owner = "p1c2u";
     repo = "openapi-core";
     rev = version;
-    hash = "sha256-+VyNPSq7S1Oz4eGf+jaeRTx0lZ8pUA+G+KZ/5PyK+to=";
+    hash = "sha256-7RjKll+z9wrax9hLS4cKpQLOvmlD+lXbk9CkZi0oSbw=";
   };
 
   postPatch = ''
-    sed -i "/^addopts/d" setup.cfg
+    # Remove arguments for pytest plugins
+    substituteInPlace pyproject.toml \
+      --replace "--cov=openapi_core" "" \
+      --replace "--cov-report=term-missing" "" \
+      --replace "--cov-report=xml" ""
   '';
 
+  patches = [
+    # Fix for openapi-spec-validator >=0.5.0
+    (fetchpatch {
+      name = "switch-to-jsonschema-spec.patch";
+      url = "https://github.com/p1c2u/openapi-core/commit/202c5b62b58b488eb9ce04a7791623748f23f19b.patch";
+      hash = "sha256-3vc4QnQEi96xUESo+27qQlzPMvC0FS7qZmXy8AWZt28=";
+    })
+  ];
+
+  nativeBuildInputs = [ poetry-core ];
   propagatedBuildInputs = [
-    attrs
-    dictpath
     isodate
-    lazy-object-proxy
+    jsonschema-spec
     more-itertools
     openapi-schema-validator
     openapi-spec-validator
+    pathable
     parse
-    six
     werkzeug
+  ] ++ lib.optionals (pythonOlder "3.9") [
+    typing-extensions
   ];
 
   checkInputs = [
@@ -59,28 +72,11 @@ buildPythonPackage rec {
     djangorestframework
     falcon
     flask
-    mock
     pytestCheckHook
     responses
     webob
   ];
 
-  disabledTestPaths = [
-    # AttributeError: 'str' object has no attribute '__name__'
-    "tests/integration/validation"
-    # requires secrets and additional configuration
-    "tests/integration/contrib/test_django.py"
-    # Unable to detect SECRET_KEY and ROOT_URLCONF
-    "tests/integration/contrib/test_django.py"
-  ];
-
-  disabledTests = [
-    # TypeError: Unexpected keyword arguments passed to pytest.raises: message
-    "test_string_format_invalid_value"
-    # Needs a fix for new PyYAML
-    "test_django_rest_framework_apiview"
-  ];
-
   pythonImportsCheck = [
     "openapi_core"
     "openapi_core.validation.request.validators"
