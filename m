From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/16] python3Packages.django-rest-registration: add changelog to meta
Date: Fri, 23 Dec 2022 14:01:33 +0000
Message-ID: <207420.patch.3f3607724fbe@nixpkgs.nixlore.dev>
In-Reply-To: <207420@nixpkgs.nixlore.dev>
References: <207420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207420/commits/3f3607724fbe3adbcc7a4142f3224bef73357eed
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-rest-registration/default.nix      | 27 +++++++++++++------
 1 file changed, 19 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/django-rest-registration/default.nix b/pkgs/development/python-modules/django-rest-registration/default.nix
index 5abdd284f49e..c1605a93d39e 100644
--- a/pkgs/development/python-modules/django-rest-registration/default.nix
+++ b/pkgs/development/python-modules/django-rest-registration/default.nix
@@ -1,11 +1,11 @@
 { lib
-, fetchFromGitHub
 , buildPythonPackage
-, python
-, pytestCheckHook
 , django
 , djangorestframework
+, fetchFromGitHub
 , pytest-django
+, pytestCheckHook
+, pythonOlder
 }:
 
 buildPythonPackage rec {
@@ -13,18 +13,28 @@ buildPythonPackage rec {
   version = "0.7.3";
   format = "setuptools";
 
+  disabled = pythonOlder "3.7";
+
   src = fetchFromGitHub {
     owner = "apragacz";
     repo = pname;
-    rev = version;
-    sha256 = "sha256-JoIeVjl5s60ilq9kU28Jo+GaYRKU61hoqy1GzYmMdZQ=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-JoIeVjl5s60ilq9kU28Jo+GaYRKU61hoqy1GzYmMdZQ=";
   };
 
-  propagatedBuildInputs = [ django djangorestframework ];
+  propagatedBuildInputs = [
+    django
+    djangorestframework
+  ];
 
-  checkInputs = [ pytestCheckHook pytest-django ];
+  checkInputs = [
+    pytestCheckHook
+    pytest-django
+  ];
 
-  pythonImportsCheck = [ "rest_registration" ];
+  pythonImportsCheck = [
+    "rest_registration"
+  ];
 
   disabledTests = [
     # This test fails on Python 3.10
@@ -36,6 +46,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "User-related REST API based on the awesome Django REST Framework";
     homepage = "https://github.com/apragacz/django-rest-registration/";
+    changelog = "https://github.com/apragacz/django-rest-registration/releases/tag/${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ sephi ];
   };
