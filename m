From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.sqlobject: specify license
Date: Wed, 21 Sep 2022 04:37:56 +0000
Message-ID: <192182.patch.848d647c3898@nixpkgs.nixlore.dev>
In-Reply-To: <192182@nixpkgs.nixlore.dev>
References: <192182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192182/commits/848d647c389834b45795301adccc1cc55508f508
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sqlobject/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sqlobject/default.nix b/pkgs/development/python-modules/sqlobject/default.nix
index 7e5715bc7b0e..2cd80b086723 100644
--- a/pkgs/development/python-modules/sqlobject/default.nix
+++ b/pkgs/development/python-modules/sqlobject/default.nix
@@ -6,6 +6,7 @@
 , pastedeploy
 , paste
 , pydispatcher
+, pythonOlder
 }:
 
 buildPythonPackage rec {
@@ -13,10 +14,12 @@ buildPythonPackage rec {
   version = "3.10.0";
   format = "setuptools";
 
+  disabled = pythonOlder "3.7";
+
   src = fetchPypi {
     pname = "SQLObject";
     inherit version;
-    sha256 = "sha256-i/wBFu8z/DS5Gtj00ZKrbuPsvqDH3O5GmbrknGbvJ7A=";
+    hash = "sha256-i/wBFu8z/DS5Gtj00ZKrbuPsvqDH3O5GmbrknGbvJ7A=";
   };
 
   propagatedBuildInputs = [
@@ -42,7 +45,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Object Relational Manager for providing an object interface to your database";
     homepage = "http://www.sqlobject.org/";
-    license = licenses.lgpl21;
+    license = licenses.lgpl21Only;
     maintainers = with maintainers; [ ];
   };
 }
