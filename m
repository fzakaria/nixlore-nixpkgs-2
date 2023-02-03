From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] python310Packages.ossfs: missing input
Date: Fri, 03 Feb 2023 15:16:00 +0000
Message-ID: <214378.patch.5dc04588f0d9@nixpkgs.nixlore.dev>
In-Reply-To: <214378@nixpkgs.nixlore.dev>
References: <214378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214378/commits/5dc04588f0d974366cb2fb73f1498c963e335091
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- relax constraints
---
 .../development/python-modules/ossfs/default.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ossfs/default.nix b/pkgs/development/python-modules/ossfs/default.nix
index 2e885552a9e7..ac5fd7276e68 100644
--- a/pkgs/development/python-modules/ossfs/default.nix
+++ b/pkgs/development/python-modules/ossfs/default.nix
@@ -4,6 +4,8 @@
 , fsspec
 , oss2
 , pythonOlder
+, setuptools-scm
+, pythonRelaxDepsHook
 }:
 
 buildPythonPackage rec {
@@ -11,7 +13,7 @@ buildPythonPackage rec {
   version = "2021.8.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "fsspec";
@@ -20,6 +22,18 @@ buildPythonPackage rec {
     hash = "sha256-5mz1OC+6kDpiLNsMwOp+bdqY2eozMpAekS6h34QiOdo=";
   };
 
+  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
+  pythonRelaxDeps = [
+    "fsspec"
+    "oss2"
+  ];
+
+  nativeBuildInputs = [
+    pythonRelaxDepsHook
+    setuptools-scm
+  ];
+
   propagatedBuildInputs = [
     fsspec
     oss2
