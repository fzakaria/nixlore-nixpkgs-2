From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] python3Packages.django-admin-sortable2: add changelog to meta
Date: Fri, 23 Dec 2022 14:01:35 +0000
Message-ID: <207420.patch.71a7045b3bf3@nixpkgs.nixlore.dev>
In-Reply-To: <207420@nixpkgs.nixlore.dev>
References: <207420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207420/commits/71a7045b3bf34713c9a18268995ddcc16ad32065
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-admin-sortable2/default.nix        | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/django-admin-sortable2/default.nix b/pkgs/development/python-modules/django-admin-sortable2/default.nix
index 7f53c238d5d5..6301348e60ec 100644
--- a/pkgs/development/python-modules/django-admin-sortable2/default.nix
+++ b/pkgs/development/python-modules/django-admin-sortable2/default.nix
@@ -1,17 +1,29 @@
-{ lib, buildPythonPackage, django_4, fetchPypi }:
+{ lib
+, buildPythonPackage
+, django_4
+, fetchPypi
+, pythonOlder
+}:
 
 buildPythonPackage rec {
   pname = "django-admin-sortable2";
   version = "2.1.4";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit version pname;
     sha256 = "sha256-fcCP8PvOWFlQL4CdEIwElfOw2UYJJp6u27EjfgMISss=";
   };
 
-  propagatedBuildInputs = [ django_4 ];
+  propagatedBuildInputs = [
+    django_4
+  ];
 
-  pythonImportsCheck = [ "adminsortable2" ];
+  pythonImportsCheck = [
+    "adminsortable2"
+  ];
 
   # Tests are very slow (end-to-end with playwright)
   doCheck = false;
@@ -19,6 +31,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Generic drag-and-drop ordering for objects in the Django admin interface";
     homepage = "https://github.com/jrief/django-admin-sortable2";
+    changelog = "https://github.com/jrief/django-admin-sortable2/blob/${version}/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [ sephi ];
   };
