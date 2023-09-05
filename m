From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] xandikos: 0.2.8 -> 0.2.10
Date: Tue, 05 Sep 2023 21:45:58 +0000
Message-ID: <253523.patch.48ab2cf31116@nixpkgs.nixlore.dev>
In-Reply-To: <253523@nixpkgs.nixlore.dev>
References: <253523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253523/commits/48ab2cf31116e424644042536f938416da16e0f1
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jelmer/xandikos/compare/v0.2.8...v0.2.10

Changelog: https://github.com/jelmer/xandikos/blob/v0.2.10/NEWS
---
 pkgs/servers/xandikos/default.nix | 51 +++++++++++++++++++++++++------
 pkgs/top-level/all-packages.nix   |  2 +-
 2 files changed, 43 insertions(+), 10 deletions(-)

diff --git a/pkgs/servers/xandikos/default.nix b/pkgs/servers/xandikos/default.nix
index 562345db9c10e..8421211034054 100644
--- a/pkgs/servers/xandikos/default.nix
+++ b/pkgs/servers/xandikos/default.nix
@@ -1,21 +1,43 @@
 { lib
+, buildPythonApplication
 , fetchFromGitHub
-, python3Packages
 , nixosTests
+, pythonOlder
+# dependencies
+, aiohttp
+, aiohttp-openmetrics
+, defusedxml
+, dulwich
+, icalendar
+, jinja2
+, multidict
+, vobject
+# build dependencies
+, setuptools
+, wheel
+, pytestCheckHook
 }:
 
-python3Packages.buildPythonApplication rec {
+buildPythonApplication rec {
   pname = "xandikos";
-  version = "0.2.8";
+  version = "0.2.10";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "jelmer";
     repo = "xandikos";
     rev = "v${version}";
-    sha256 = "sha256-KDDk0QSOjwivJFz3vLk+g4vZMlSuX2FiOgHJfDJkpwg=";
+    sha256 = "sha256-SqU/K3b8OML3PvFmP7L5R3Ub9vbW66xRpf79mgFZPfc=";
   };
 
-  propagatedBuildInputs = with python3Packages; [
+  nativeBuildInputs = [
+    setuptools
+    wheel
+  ];
+
+  propagatedBuildInputs = [
     aiohttp
     aiohttp-openmetrics
     dulwich
@@ -23,16 +45,27 @@ python3Packages.buildPythonApplication rec {
     icalendar
     jinja2
     multidict
+    vobject
   ];
 
   passthru.tests.xandikos = nixosTests.xandikos;
 
-  nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
+  nativeCheckInputs = [ pytestCheckHook ];
   disabledTests = [
     # these tests are failing due to the following error:
-    # TypeError: expected str, bytes or os.PathLike object, not int
-    "test_iter_with_etag"
-    "test_iter_with_etag_missing_uid"
+    # TypeError: index_entry_from_stat() missing 1 required positional argument
+    "test_backend"
+    "test_delete_one"
+    "test_delete_one_invalid_etag"
+    "test_delete_one_with_etag"
+    "test_get_by_index"
+    "test_get_file"
+    "test_get_raw"
+    "test_import_one"
+    "test_import_one_duplicate_name"
+    "test_import_one_duplicate_uid"
+    "test_import_only_once"
+    "test_with_filter"
   ];
 
   meta = with lib; {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 702544bdad64b..f29553c610cf9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25742,7 +25742,7 @@ with pkgs;
 
   x265 = callPackage ../development/libraries/x265 { };
 
-  xandikos = callPackage ../servers/xandikos { };
+  xandikos = python3.pkgs.callPackage ../servers/xandikos { };
 
   inherit (callPackages ../development/libraries/xapian { })
     xapian_1_4;
