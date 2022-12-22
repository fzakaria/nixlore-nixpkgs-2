From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] python310Packages.quantiphy: add changelog to meta
Date: Thu, 22 Dec 2022 01:06:17 +0000
Message-ID: <207188.patch.b0d10bb3a2b6@nixpkgs.nixlore.dev>
In-Reply-To: <207188@nixpkgs.nixlore.dev>
References: <207188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207188/commits/b0d10bb3a2b61ded17bad25bb1102f6b8ac00922
X-GitHub-Login: jpetrucciani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add pythonImportsCheck
---
 .../python-modules/quantiphy/default.nix       | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/quantiphy/default.nix b/pkgs/development/python-modules/quantiphy/default.nix
index bcc9b4d78a90..12c54353eecf 100644
--- a/pkgs/development/python-modules/quantiphy/default.nix
+++ b/pkgs/development/python-modules/quantiphy/default.nix
@@ -15,19 +15,26 @@
 buildPythonPackage rec {
   pname = "quantiphy";
   version = "2.18";
+  format = "pyproject";
+
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "KenKundert";
     repo = "quantiphy";
     rev = "v${version}";
-    sha256 = "sha256-KXZQTal5EQDrMNV9QKeuLeYYDaMfAJlEDEagq2XG9/Q=";
+    hash = "sha256-KXZQTal5EQDrMNV9QKeuLeYYDaMfAJlEDEagq2XG9/Q=";
   };
 
-  format = "pyproject";
   nativeBuildInputs = [
     flitBuildHook
   ];
+
+  propagatedBuildInputs = [
+    quantiphy-eval
+    rkm-codes
+  ];
+
   checkInputs = [
     inform
     parametrize-from-file
@@ -35,14 +42,15 @@ buildPythonPackage rec {
     setuptools
     voluptuous
   ];
-  propagatedBuildInputs = [
-    quantiphy-eval
-    rkm-codes
+
+  pythonImportsCheck = [
+    "quantiphy"
   ];
 
   meta = with lib; {
     description = "Module for physical quantities (numbers with units)";
     homepage = "https://quantiphy.readthedocs.io";
+    changelog = "https://github.com/KenKundert/quantiphy/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ jpetrucciani ];
   };
