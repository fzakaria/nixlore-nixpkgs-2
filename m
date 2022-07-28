From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.metar: Enable more tests
Date: Thu, 28 Jul 2022 09:52:37 +0000
Message-ID: <183266.patch.52dc0e13556f@nixpkgs.nixlore.dev>
In-Reply-To: <183266@nixpkgs.nixlore.dev>
References: <183266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183266/commits/52dc0e13556f42aba339339ae69a20af5d9a1421
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/metar/default.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/metar/default.nix b/pkgs/development/python-modules/metar/default.nix
index 3c013e071b6d..5fb1804dc64f 100644
--- a/pkgs/development/python-modules/metar/default.nix
+++ b/pkgs/development/python-modules/metar/default.nix
@@ -17,20 +17,24 @@ buildPythonPackage rec {
   };
 
   patches = [
+    # Fix flapping test; https://github.com/python-metar/python-metar/issues/161
     (fetchpatch {
-      # Fix flapping test; https://github.com/python-metar/python-metar/issues/161
       url = "https://github.com/python-metar/python-metar/commit/716fa76682e6c2936643d1cf62e3d302ef29aedd.patch";
       hash = "sha256-y82NN+KDryOiH+eG+2ycXCO9lqQLsah4+YpGn6lM2As=";
+      name = "fix_flapping_test.patch";
     })
-  ];
-
-  checkInputs = [ pytestCheckHook ];
 
-  disabledTests = [
+    # Fix circumvent a sometimes impossible test
     # https://github.com/python-metar/python-metar/issues/165
-    "test_033_parseTime_auto_month"
+    (fetchpatch {
+      url = "https://github.com/python-metar/python-metar/commit/b675f4816d15fbfc27e23ba9a40cdde8bb06a552.patch";
+      hash = "sha256-v+E3Ckwxb42mpGzi2C3ka96wHvurRNODMU3xLxDoVZI=";
+      name = "fix_impossible_test.patch";
+    })
   ];
 
+  checkInputs = [ pytestCheckHook ];
+
   pythonImportsCheck = [ "metar" ];
 
   meta = with lib; {
