From: "Sauyon Lee" <2347889+sauyon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.simple-di: bring up to standard
Date: Thu, 28 Oct 2021 05:45:23 +0000
Message-ID: <143306.patch.cb4a7d49a517@nixpkgs.nixlore.dev>
In-Reply-To: <143306@nixpkgs.nixlore.dev>
References: <143306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143306/commits/cb4a7d49a517b5cb2df68c40193b465fe176ed63
X-GitHub-Login: sauyon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/simple_di/default.nix | 11 +++++++++--
 pkgs/top-level/python-packages.nix                    |  2 +-
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/simple_di/default.nix b/pkgs/development/python-modules/simple_di/default.nix
index 7421ccdb6367..4977c3a4bf14 100644
--- a/pkgs/development/python-modules/simple_di/default.nix
+++ b/pkgs/development/python-modules/simple_di/default.nix
@@ -8,9 +8,9 @@
 }:
 
 buildPythonPackage rec {
-  version = "0.1.2";
   pname = "simple_di";
-  disabled = pythonOlder "3.6.1";
+  version = "0.1.2";
+  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
@@ -24,6 +24,13 @@ buildPythonPackage rec {
     dataclasses
   ];
 
+  pythonImportsCheck = [
+    "simple_di"
+  ];
+
+  # pypi distribution contains no tests
+  doCheck = false;
+
   meta = {
     description = "Simple dependency injection library";
     homepage = "https://github.com/bentoml/simple_di";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 02c59fa0fb63..9539adaabb1a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8470,7 +8470,7 @@ in {
 
   simplekml = callPackage ../development/python-modules/simplekml { };
 
-  simple_di = callPackage ../development/python-modules/simple_di { };
+  simple-di = callPackage ../development/python-modules/simple_di { };
 
   simple-rest-client = callPackage ../development/python-modules/simple-rest-client { };
 
