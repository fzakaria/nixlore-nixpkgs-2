From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.pycatch22: use new parameter
Date: Wed, 20 Sep 2023 14:37:09 +0000
Message-ID: <256313.patch.5587474b0930@nixpkgs.nixlore.dev>
In-Reply-To: <256313@nixpkgs.nixlore.dev>
References: <256313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256313/commits/5587474b0930cb39e8127afbdcde0f92a1b851da
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pycatch22/default.nix         | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pycatch22/default.nix b/pkgs/development/python-modules/pycatch22/default.nix
index 885701ee6033..5fea89e740a3 100644
--- a/pkgs/development/python-modules/pycatch22/default.nix
+++ b/pkgs/development/python-modules/pycatch22/default.nix
@@ -3,21 +3,26 @@
 , fetchFromGitHub
 , setuptools
 , pandas
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "pycatch22";
   version = "0.4.3";
-  format = "pyproject";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "DynamicsAndNeuralSystems";
     repo = "pycatch22";
-    rev = "v${version}";
+    rev = "refs/tags/v${version}";
     hash = "sha256-wjMklOzU9I3Y2HdZ+rOTiffoKda+6X9zwDsmB+HXrSY=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  nativeBuildInputs = [
+    setuptools
+  ];
 
   nativeCheckInputs = [
     pandas
@@ -32,7 +37,10 @@ buildPythonPackage rec {
 
     runHook postCheck
   '';
-  pythonImportsCheck = [ "pycatch22" ];
+
+  pythonImportsCheck = [
+    "pycatch22"
+  ];
 
   meta = with lib; {
     description = "Python implementation of catch22";
