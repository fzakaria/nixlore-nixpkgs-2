From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.openapi-core: disable failing tests
Date: Sat, 26 Mar 2022 21:47:06 +0000
Message-ID: <165880.patch.2a8260767967@nixpkgs.nixlore.dev>
In-Reply-To: <165880@nixpkgs.nixlore.dev>
References: <165880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165880/commits/2a8260767967d4d6b2a27471cba601616e5ca13a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/openapi-core/default.nix   | 55 +++++++++++--------
 1 file changed, 32 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/openapi-core/default.nix b/pkgs/development/python-modules/openapi-core/default.nix
index 0d48ab04a1db..199ea38ae4ab 100644
--- a/pkgs/development/python-modules/openapi-core/default.nix
+++ b/pkgs/development/python-modules/openapi-core/default.nix
@@ -1,34 +1,40 @@
 { lib
+, attrs
 , buildPythonPackage
+, dictpath
+, django
+, djangorestframework
+, falcon
 , fetchFromGitHub
+, flask
 , isodate
-, dictpath
-, openapi-spec-validator
-, openapi-schema-validator
-, six
 , lazy-object-proxy
-, attrs
-, werkzeug
-, parse
+, mock
 , more-itertools
+, openapi-schema-validator
+, openapi-spec-validator
+, parse
 , pytestCheckHook
-, falcon
-, flask
-, django
-, djangorestframework
+, pythonOlder
 , responses
-, mock
+, six
+, webob
+, werkzeug
+, python
 }:
 
 buildPythonPackage rec {
   pname = "openapi-core";
   version = "0.14.2";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "p1c2u";
     repo = "openapi-core";
     rev = version;
-    sha256 = "1npsibyf8zx6z230yl19kyap8g25kqvgm7z1w6rm6jxv58yqsp7r";
+    hash = "sha256-+VyNPSq7S1Oz4eGf+jaeRTx0lZ8pUA+G+KZ/5PyK+to=";
   };
 
   postPatch = ''
@@ -36,31 +42,34 @@ buildPythonPackage rec {
   '';
 
   propagatedBuildInputs = [
-    isodate
+    attrs
     dictpath
-    openapi-spec-validator
+    isodate
+    lazy-object-proxy
+    more-itertools
     openapi-schema-validator
+    openapi-spec-validator
+    parse
     six
-    lazy-object-proxy
-    attrs
     werkzeug
-    parse
-    more-itertools
   ];
 
   checkInputs = [
-    pytestCheckHook
-    falcon
-    flask
     django
     djangorestframework
-    responses
+    falcon
+    flask
     mock
+    pytestCheckHook
+    responses
+    webob
   ];
 
   disabledTestPaths = [
     # AttributeError: 'str' object has no attribute '__name__'
     "tests/integration/validation"
+    # Unable to detect SECRET_KEY and ROOT_URLCONF
+    "tests/integration/contrib/test_django.py"
   ];
 
   disabledTests = [
