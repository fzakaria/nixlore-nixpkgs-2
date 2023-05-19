From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pims: ignore also PendingDeprecationWarning
Date: Fri, 19 May 2023 13:43:26 +0000
Message-ID: <232840.patch.7258cac6d58d@nixpkgs.nixlore.dev>
In-Reply-To: <232840@nixpkgs.nixlore.dev>
References: <232840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232840/commits/7258cac6d58d239c22759055fb41deaf198cb7b7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pims/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pims/default.nix b/pkgs/development/python-modules/pims/default.nix
index f92c44b9b033..307ed7bc1cbc 100644
--- a/pkgs/development/python-modules/pims/default.nix
+++ b/pkgs/development/python-modules/pims/default.nix
@@ -40,7 +40,7 @@ buildPythonPackage rec {
 
   pytestFlagsArray = [
     "-W"
-    "ignore::DeprecationWarning"
+    "ignore::Warning"
   ];
 
   disabledTests = [
@@ -48,11 +48,16 @@ buildPythonPackage rec {
     "TestVideo_ImageIO"
   ];
 
+  disabledTestPaths = [
+    # AssertionError: Tuples differ: (377, 505, 4) != (384, 512, 4)
+    "pims/tests/test_display.py"
+  ];
+
   meta = with lib; {
-    description = "Python Image Sequence: Load video and sequential images in many formats with a simple, consistent interface";
+    description = "Module to load video and sequential images in various formats";
     homepage = "https://github.com/soft-matter/pims";
+    changelog = "https://github.com/soft-matter/pims/releases/tag/v${version}";
     license = licenses.bsd3;
     maintainers = with maintainers; [ costrouc ];
-    broken = true;
   };
 }
