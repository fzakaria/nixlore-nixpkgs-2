From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.deprecated: switch to pytestCheckHook
Date: Fri, 10 Sep 2021 12:19:07 +0000
Message-ID: <137268.patch.bcfd18344fe2@nixpkgs.nixlore.dev>
In-Reply-To: <137268@nixpkgs.nixlore.dev>
References: <137268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137268/commits/bcfd18344fe26f5e50f3503b2682ec091da6036b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/deprecated/default.nix     | 20 +++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/deprecated/default.nix b/pkgs/development/python-modules/deprecated/default.nix
index f54d6f8cd13f..40c20a40c20c 100644
--- a/pkgs/development/python-modules/deprecated/default.nix
+++ b/pkgs/development/python-modules/deprecated/default.nix
@@ -2,24 +2,32 @@
 , fetchPypi
 , buildPythonPackage
 , wrapt
-, pytest
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
-  pname = "Deprecated";
+  pname = "deprecated";
   version = "1.2.13";
 
   src = fetchPypi {
-    inherit pname version;
+    pname = "Deprecated";
+    inherit version;
     sha256 = "sha256-Q6xTNdqQwxwkugKK9TapHUHVP55pAd2wIbzFcs5E440=";
   };
 
-  propagatedBuildInputs = [ wrapt ];
-  checkInputs = [ pytest ];
+  propagatedBuildInputs = [
+    wrapt
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "deprecated" ];
+
   meta = with lib; {
     homepage = "https://github.com/tantale/deprecated";
     description = "Python @deprecated decorator to deprecate old python classes, functions or methods";
-    platforms = platforms.all;
     license = licenses.mit;
     maintainers = with maintainers; [ tilpner ];
   };
