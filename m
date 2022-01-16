From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.ripe-atlas-sagan: add optional dependency
Date: Sun, 16 Jan 2022 22:17:28 +0000
Message-ID: <155267.patch.19c8149641c9@nixpkgs.nixlore.dev>
In-Reply-To: <155267@nixpkgs.nixlore.dev>
References: <155267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155267/commits/19c8149641c98c513ed5aec68f9fbd24621df278
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ripe-atlas-sagan/default.nix              | 29 ++++++++++++++-----
 1 file changed, 21 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/ripe-atlas-sagan/default.nix b/pkgs/development/python-modules/ripe-atlas-sagan/default.nix
index ae536ba96894..3b3b16ce78e5 100644
--- a/pkgs/development/python-modules/ripe-atlas-sagan/default.nix
+++ b/pkgs/development/python-modules/ripe-atlas-sagan/default.nix
@@ -1,38 +1,51 @@
 { lib
 , buildPythonPackage
-, python-dateutil
-, pytz
 , cryptography
-, pytest
-, pytestCheckHook
 , fetchFromGitHub
+, pytestCheckHook
+, python-dateutil
+, pythonOlder
+, pytz
+, ujson
 }:
 
 buildPythonPackage rec {
   pname = "ripe-atlas-sagan";
   version = "1.3.1";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "RIPE-NCC";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-xIBIKsQvDmVBa/C8/7Wr3WKeepHaGhoXlgatXSUtWLA=";
+    hash = "sha256-xIBIKsQvDmVBa/C8/7Wr3WKeepHaGhoXlgatXSUtWLA=";
   };
 
   propagatedBuildInputs = [
+    cryptography
     python-dateutil
     pytz
-    cryptography
   ];
 
+  passthru.optional-dependencies = {
+    fast = [
+      ujson
+    ];
+  };
+
   checkInputs = [
     pytestCheckHook
   ];
 
-  pytestFlagsArray = [ "tests/*.py" ];
+  pytestFlagsArray = [
+    "tests/*.py"
+  ];
 
   disabledTests = [
-    "test_invalid_country_code"  # This test fail for unknown reason, I suspect it to be flaky.
+    # This test fail for unknown reason, I suspect it to be flaky.
+    "test_invalid_country_code"
   ];
 
   pythonImportsCheck = [
