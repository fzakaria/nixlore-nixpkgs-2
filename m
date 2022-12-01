From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python310Packages.django-postgresql-netfields: add changelog to meta
Date: Thu, 01 Dec 2022 17:51:47 +0000
Message-ID: <203970.patch.2210841466d2@nixpkgs.nixlore.dev>
In-Reply-To: <203970@nixpkgs.nixlore.dev>
References: <203970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203970/commits/2210841466d2d45d073bf6d43ab18bdee4d74ae9
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- disable on unsupported Python releases
- add pythonImportsCheck
---
 .../django-postgresql-netfields/default.nix   | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/django-postgresql-netfields/default.nix b/pkgs/development/python-modules/django-postgresql-netfields/default.nix
index 2e440ed4f063..a78d45a236d1 100644
--- a/pkgs/development/python-modules/django-postgresql-netfields/default.nix
+++ b/pkgs/development/python-modules/django-postgresql-netfields/default.nix
@@ -10,8 +10,11 @@
 }:
 
 buildPythonPackage rec {
-  version = "1.3.0";
   pname = "django-postgresql-netfields";
+  version = "1.3.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "jimfunk";
@@ -20,6 +23,12 @@ buildPythonPackage rec {
     hash = "sha256-I+X4yfadtiiZlW7QhfwVbK1qyWn/khH9fWXszCo9uro=";
   };
 
+  propagatedBuildInputs = [
+    django
+    netaddr
+    six
+  ];
+
   # tests need a postgres database
   doCheck = false;
 
@@ -33,15 +42,15 @@ buildPythonPackage rec {
     # psycopg2
   # ];
 
-  propagatedBuildInputs = [
-    django
-    netaddr
-    six
+  pythonImportsCheck = [
+    "netfields"
   ];
 
   meta = with lib; {
     description = "Django PostgreSQL netfields implementation";
     homepage = "https://github.com/jimfunk/django-postgresql-netfields";
+    changelog = "https://github.com/jimfunk/django-postgresql-netfields/blob/v${version}/CHANGELOG";
     license = licenses.bsd2;
+    maintainers = with maintainers; [ ];
   };
 }
