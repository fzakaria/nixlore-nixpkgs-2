From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pylast: enable tests
Date: Thu, 18 Mar 2021 09:23:11 +0000
Message-ID: <116725.patch.35abe19ff004@nixpkgs.nixlore.dev>
In-Reply-To: <116725@nixpkgs.nixlore.dev>
References: <116725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116725/commits/35abe19ff00482f3f527991499d8936dc52aebe9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pylast/default.nix         | 21 +++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pylast/default.nix b/pkgs/development/python-modules/pylast/default.nix
index 6aee07db8a83..b16ea62717a5 100644
--- a/pkgs/development/python-modules/pylast/default.nix
+++ b/pkgs/development/python-modules/pylast/default.nix
@@ -1,10 +1,12 @@
 { lib
 , buildPythonPackage
-, fetchPypi
 , certifi
-, six
-, setuptools-scm
+, fetchPypi
+, flaky
+, pytestCheckHook
 , pythonOlder
+, setuptools-scm
+, six
 }:
 
 buildPythonPackage rec {
@@ -19,10 +21,17 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [ setuptools-scm ];
 
-  propagatedBuildInputs = [ certifi six ];
+  propagatedBuildInputs = [
+    certifi
+    six
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+    flaky
+  ];
 
-  # tests require last.fm credentials
-  doCheck = false;
+  pythonImportsCheck = [ "pylast" ];
 
   meta = with lib; {
     description = "Python interface to last.fm (and compatibles)";
