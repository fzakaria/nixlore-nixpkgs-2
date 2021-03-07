From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/79] pythonPackages.smbus-cffi: switch to disabledTestPaths, cleanup
Date: Sun, 07 Mar 2021 21:01:53 +0000
Message-ID: <115365.patch.ac6f1388a14e@nixpkgs.nixlore.dev>
In-Reply-To: <115365@nixpkgs.nixlore.dev>
References: <115365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115365/commits/ac6f1388a14e885993d4783afd2f4d051f82a8f5
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/smbus-cffi/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/smbus-cffi/default.nix b/pkgs/development/python-modules/smbus-cffi/default.nix
index 6715cfd60d95..a854f825c1a4 100644
--- a/pkgs/development/python-modules/smbus-cffi/default.nix
+++ b/pkgs/development/python-modules/smbus-cffi/default.nix
@@ -26,16 +26,18 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ cffi ];
 
+  checkInputs = [ pytestCheckHook pyserial ];
+
   installCheckPhase = ''
     # we want to import the installed module that also contains the compiled library
-    rm -rf smbus
+    rm -r smbu
     runHook pytestCheckPhase
   '';
 
   # requires hardware access
-  pytestFlagsArray = [ "--ignore=test/test_smbus_integration.py" ];
-
-  checkInputs = [ pytestCheckHook pyserial ];
+  disabledTestPaths = [
+    "test/test_smbus_integration.py"
+  ];
 
   meta = with lib; {
     description = "Python module for SMBus access through Linux I2C /dev interface";
