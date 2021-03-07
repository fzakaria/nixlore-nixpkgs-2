From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 65/79] pythonPackages.subunit: switch to pytestCheckHook
Date: Sun, 07 Mar 2021 21:01:55 +0000
Message-ID: <115365.patch.2bbd85120f54@nixpkgs.nixlore.dev>
In-Reply-To: <115365@nixpkgs.nixlore.dev>
References: <115365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115365/commits/2bbd85120f545daaa3805699e7a053425c64c268
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/subunit/default.nix        | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/subunit/default.nix b/pkgs/development/python-modules/subunit/default.nix
index f46226891877..e393b82e704b 100644
--- a/pkgs/development/python-modules/subunit/default.nix
+++ b/pkgs/development/python-modules/subunit/default.nix
@@ -4,11 +4,10 @@
 , cppunit
 , pkg-config
 , subunit
-
 # python dependencies
 , fixtures
 , hypothesis
-, pytest
+, pytestCheckHook
 , testscenarios
 , testtools
 }:
@@ -17,15 +16,21 @@ buildPythonPackage {
   inherit (subunit) name src meta;
 
   nativeBuildInputs = [ pkg-config ];
+
   buildInputs = [ check cppunit ];
+
   propagatedBuildInputs = [ testtools ];
 
-  checkInputs = [ testscenarios hypothesis fixtures pytest ];
+  checkInputs = [ testscenarios hypothesis fixtures pytestCheckHook ];
+
+  pytestFlagsArray = [
+    "python/subunit"
+  ];
+
   # ignore tests which call shell code, or call methods which haven't been implemented
-  checkPhase = ''
-    pytest python/subunit \
-      --ignore=python/subunit/tests/test_{output_filter,test_protocol{,2}}.py
-  '';
+  disabledTestPaths = [
+      "python/subunit/tests/test_{output_filter,test_protocol{,2}}.py"
+  ];
 
   patchPhase = ''
     sed -i 's/version=VERSION/version="${subunit.version}"/' setup.py
