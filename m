From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/79] pythonPackages.javaproperties: switch to disabledTestPaths
Date: Sun, 07 Mar 2021 21:01:23 +0000
Message-ID: <115365.patch.2a23e16d7a0a@nixpkgs.nixlore.dev>
In-Reply-To: <115365@nixpkgs.nixlore.dev>
References: <115365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115365/commits/2a23e16d7a0a13f8b59a011e031214eb85c7904a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/javaproperties/default.nix       | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/javaproperties/default.nix b/pkgs/development/python-modules/javaproperties/default.nix
index a9acf380da10..4cddbb4ee0d6 100644
--- a/pkgs/development/python-modules/javaproperties/default.nix
+++ b/pkgs/development/python-modules/javaproperties/default.nix
@@ -18,11 +18,20 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ six ];
 
   checkInputs = [ dateutil pytest ];
-  checkPhase = ''
+
+  preCheck = ''
     rm tox.ini
-    pytest -k 'not dumps and not time' --ignore=test/test_propclass.py
   '';
 
+  disabledTestPaths = [
+    "test/test_propclass.py"
+  ];
+
+  disabledTests = [
+    "dumps"
+    "time"
+  ];
+
   meta = with lib; {
     description = "Microsoft Azure API Management Client Library for Python";
     homepage = "https://github.com/Azure/azure-sdk-for-python";
