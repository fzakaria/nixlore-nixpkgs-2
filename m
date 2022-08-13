From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python310Packages.ttp: Enable more tests
Date: Sat, 13 Aug 2022 09:45:31 +0000
Message-ID: <186417.patch.a533f8d06efd@nixpkgs.nixlore.dev>
In-Reply-To: <186417@nixpkgs.nixlore.dev>
References: <186417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186417/commits/a533f8d06efdaf61c4187d0a14f1682932312a90
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ttp/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/ttp/default.nix b/pkgs/development/python-modules/ttp/default.nix
index afa66b288ab2..bf9457d2dcfe 100644
--- a/pkgs/development/python-modules/ttp/default.nix
+++ b/pkgs/development/python-modules/ttp/default.nix
@@ -14,6 +14,8 @@
 , tabulate
 , ttp-templates
 , yangson
+, n2g
+, nornir
 }:
 
 buildPythonPackage rec {
@@ -39,9 +41,9 @@ buildPythonPackage rec {
     deepdiff
     geoip2
     jinja2
-    # n2g unpackaged
+    n2g
     netmiko
-    # nornir unpackaged
+    nornir
     openpyxl
     tabulate
     yangson
@@ -58,8 +60,6 @@ buildPythonPackage rec {
   ];
 
   disabledTestPaths = [
-    # missing package n2g
-    "test/pytest/test_N2G_formatter.py"
     # missing test file
     "test/pytest/test_extend_tag.py"
   ];
@@ -84,8 +84,6 @@ buildPythonPackage rec {
     # Missing .xslx files *shrug*
     "test_excel_formatter_update"
     "test_excel_formatter_update_using_result_kwargs"
-    # missing package n2g
-    "test_n2g_formatter"
     # missing test files
     "test_TTP_CACHE_FOLDER_env_variable_usage"
     # requires additional network setup
