From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python310Packages.pytest-instafail: add missing input
Date: Sun, 02 Apr 2023 10:01:26 +0000
Message-ID: <224347.patch.0d327fef459d@nixpkgs.nixlore.dev>
In-Reply-To: <224347@nixpkgs.nixlore.dev>
References: <224347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224347/commits/0d327fef459d6617d0d547809256a6a1fd6849d2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pytest-instafail/default.nix               | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-instafail/default.nix b/pkgs/development/python-modules/pytest-instafail/default.nix
index 69b9a8b17c8e..256c3c582a29 100644
--- a/pkgs/development/python-modules/pytest-instafail/default.nix
+++ b/pkgs/development/python-modules/pytest-instafail/default.nix
@@ -1,6 +1,7 @@
-{ buildPythonPackage
+{ lib
+, buildPythonPackage
 , fetchPypi
-, lib
+, pytest
 , pytestCheckHook
 }:
 
@@ -13,8 +14,17 @@ buildPythonPackage rec {
     sha256 = "sha256-M6YG9+DI5kbcO/7g1eOkt7eO98NhaM+h89k698pwbJ4=";
   };
 
-  nativeCheckInputs = [ pytestCheckHook ];
-  pythonImportsCheck = [ "pytest_instafail" ];
+  buildInputs = [
+    pytest
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "pytest_instafail"
+  ];
 
   meta = with lib; {
     description = "pytest plugin that shows failures and errors instantly instead of waiting until the end of test session";
