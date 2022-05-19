From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.django-rest-auth: adopt, prepare to run tests
Date: Thu, 19 May 2022 00:19:27 +0000
Message-ID: <173553.patch.11820f11df27@nixpkgs.nixlore.dev>
In-Reply-To: <173553@nixpkgs.nixlore.dev>
References: <173553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173553/commits/11820f11df27d0cb8dcfb68913f3a020f8be3e81
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-rest-auth/default.nix              | 46 ++++++++++++++-----
 1 file changed, 34 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/django-rest-auth/default.nix b/pkgs/development/python-modules/django-rest-auth/default.nix
index e04581b3574b..ac7fc4813e71 100644
--- a/pkgs/development/python-modules/django-rest-auth/default.nix
+++ b/pkgs/development/python-modules/django-rest-auth/default.nix
@@ -1,29 +1,51 @@
-{ lib,
-  fetchPypi,
-  django,
-  djangorestframework,
-  six,
-  buildPythonPackage
+{ lib
+ , buildPythonPackage
+, fetchFromGitHub
+, django
+, django-allauth
+, djangorestframework
+, drf-jwt
+, responses
+, six
 }:
 
 buildPythonPackage rec {
   pname = "django-rest-auth";
   version = "0.9.5";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "f11e12175dafeed772f50d740d22caeab27e99a3caca24ec65e66a8d6de16571";
+  src = fetchFromGitHub {
+    owner = "Tivix";
+    repo = "django-rest-auth";
+    rev = version;
+    sha256 = "sha256-rCChUHv8sTEFErDCZnPN5b5XVtMJ7JNVZwBYF3d99mY=";
   };
 
-  propagatedBuildInputs = [ django djangorestframework six ];
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "djangorestframework-jwt" "drf-jwt"
+  '';
 
-  # pypi release does not include tests
+  propagatedBuildInputs = [
+    django
+    djangorestframework
+    six
+  ];
+
+  checkInputs = [
+    django-allauth
+    drf-jwt
+    responses
+  ];
+
+  # tests are icnompatible with current django version
   doCheck = false;
 
+  pythonImportsCheck = [ "rest_auth" ];
+
   meta = with lib; {
     description = "Django app that makes registration and authentication easy";
     homepage = "https://github.com/Tivix/django-rest-auth";
     license = licenses.mit;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ SuperSandro2000 ];
   };
 }
