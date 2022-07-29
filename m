From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.faraday-plugins: Enable more tests
Date: Fri, 29 Jul 2022 12:03:18 +0000
Message-ID: <183649.patch.ca6ee3b8906c@nixpkgs.nixlore.dev>
In-Reply-To: <183649@nixpkgs.nixlore.dev>
References: <183649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183649/commits/ca6ee3b8906cbc09340fd1de42ee397888d64431
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/faraday-plugins/default.nix      | 13 ++-----------
 .../development/python-modules/wordfreq/default.nix |  1 +
 2 files changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/faraday-plugins/default.nix b/pkgs/development/python-modules/faraday-plugins/default.nix
index b70e239b4e94..f94837d7a355 100644
--- a/pkgs/development/python-modules/faraday-plugins/default.nix
+++ b/pkgs/development/python-modules/faraday-plugins/default.nix
@@ -12,6 +12,7 @@
 , requests
 , simplejson
 , tabulate
+, faraday
 }:
 
 buildPythonPackage rec {
@@ -40,20 +41,10 @@ buildPythonPackage rec {
   ];
 
   checkInputs = [
+    faraday
     pytestCheckHook
   ];
 
-  disabledTestPaths = [
-    # faraday itself is currently not available
-    "tests/test_report_collection.py"
-  ];
-
-  disabledTests = [
-    # Fail because of missing faraday
-    "test_detect_report"
-    "test_process_report_summary"
-  ];
-
   pythonImportsCheck = [
     "faraday_plugins"
   ];
diff --git a/pkgs/development/python-modules/wordfreq/default.nix b/pkgs/development/python-modules/wordfreq/default.nix
index 72a2f013928d..4ebf9c941aff 100644
--- a/pkgs/development/python-modules/wordfreq/default.nix
+++ b/pkgs/development/python-modules/wordfreq/default.nix
@@ -37,6 +37,7 @@ buildPythonPackage rec {
   '';
 
   checkInputs = [ pytestCheckHook ];
+
   disabledTests = [
     # These languages require additional dictionaries that aren't packaged
     "test_languages"
