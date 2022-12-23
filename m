From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] python310Packages.django-phonenumber-field: add changelog to meta
Date: Fri, 23 Dec 2022 14:01:38 +0000
Message-ID: <207420.patch.9086b530ff84@nixpkgs.nixlore.dev>
In-Reply-To: <207420@nixpkgs.nixlore.dev>
References: <207420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207420/commits/9086b530ff84990bb73ac7341f10219ffb4dff47
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-phonenumber-field/default.nix      | 34 +++++++++++++------
 1 file changed, 24 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/django-phonenumber-field/default.nix b/pkgs/development/python-modules/django-phonenumber-field/default.nix
index b8091acd659a..8af5e8fee892 100644
--- a/pkgs/development/python-modules/django-phonenumber-field/default.nix
+++ b/pkgs/development/python-modules/django-phonenumber-field/default.nix
@@ -1,11 +1,12 @@
 { lib
-, fetchFromGitHub
-, buildPythonPackage
-, python
 , babel
+, buildPythonPackage
 , django
 , djangorestframework
+, fetchFromGitHub
 , phonenumbers
+, python
+, pythonOlder
 , setuptools-scm
 }:
 
@@ -14,22 +15,34 @@ buildPythonPackage rec {
   version = "6.4.0";
   format = "pyproject";
 
+  disabled = pythonOlder "3.7";
+
   src = fetchFromGitHub {
     owner = "stefanfoulis";
     repo = pname;
-    rev = version;
-    sha256 = "sha256-rrJTCWn1mFV4QQu8wyLDxheHkZQ/FIE7mRC/9nXNSaM=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-rrJTCWn1mFV4QQu8wyLDxheHkZQ/FIE7mRC/9nXNSaM=";
   };
 
-  nativeBuildInputs = [ setuptools-scm ];
+  SETUPTOOLS_SCM_PRETEND_VERSION = version;
 
-  propagatedBuildInputs = [ django phonenumbers babel ];
+  nativeBuildInputs = [
+    setuptools-scm
+  ];
 
-  checkInputs = [ djangorestframework ];
+  propagatedBuildInputs = [
+    django
+    phonenumbers
+    babel
+  ];
 
-  pythonImportsCheck = [ "phonenumber_field" ];
+  checkInputs = [
+    djangorestframework
+  ];
 
-  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+  pythonImportsCheck = [
+    "phonenumber_field"
+  ];
 
   checkPhase = ''
     ${python.interpreter} -m django test --settings tests.settings
@@ -38,6 +51,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "A django model and form field for normalised phone numbers using python-phonenumbers";
     homepage = "https://github.com/stefanfoulis/django-phonenumber-field/";
+    changelog = "https://github.com/stefanfoulis/django-phonenumber-field/releases/tag/${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ sephi ];
   };
