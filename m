From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python310Packages.databricks-sql-connector: 2.2.1 -> 2.3.0
Date: Fri, 17 Feb 2023 23:31:07 +0000
Message-ID: <216884.patch.644fd982a92f@nixpkgs.nixlore.dev>
In-Reply-To: <216884@nixpkgs.nixlore.dev>
References: <216884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216884/commits/644fd982a92f6d5924f6797e6ba68dacb804c69b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/databricks/databricks-sql-python/compare/refs/tags/v2.2.1...v2.3.0

Changelog: https://github.com/databricks/databricks-sql-python/blob/v2.3.0/CHANGELOG.md
---
 .../databricks-sql-connector/default.nix      | 26 ++++++++++++-------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/databricks-sql-connector/default.nix b/pkgs/development/python-modules/databricks-sql-connector/default.nix
index 9c23e39c4871..5c01cb734d75 100644
--- a/pkgs/development/python-modules/databricks-sql-connector/default.nix
+++ b/pkgs/development/python-modules/databricks-sql-connector/default.nix
@@ -1,17 +1,21 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, thrift
+, lz4
+, numpy
+, oauthlib
 , pandas
-, pyarrow
 , poetry-core
+, pyarrow
 , pytestCheckHook
 , pythonOlder
+, pythonRelaxDepsHook
+, thrift
 }:
 
 buildPythonPackage rec {
   pname = "databricks-sql-connector";
-  version = "2.2.1";
+  version = "2.3.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -20,22 +24,26 @@ buildPythonPackage rec {
     owner = "databricks";
     repo = "databricks-sql-python";
     rev = "refs/tags/v${version}";
-    hash = "sha256-EMLUXGeVGIXFeaMvaJ+crivRZtOt7W/LCycIO2gwqXA=";
+    hash = "sha256-XyDkL/bGnivx7MRG86vGS69mKdrWw7kKiuvQfBYFKVQ=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace 'thrift = "^0.13.0"' 'thrift = ">=0.13.0,<1.0.0"'
-  '';
+  pythonRelaxDeps = [
+    "numpy"
+    "thrift"
+  ];
 
   nativeBuildInputs = [
     poetry-core
+    pythonRelaxDepsHook
   ];
 
   propagatedBuildInputs = [
-    thrift
+    lz4
+    numpy
+    oauthlib
     pandas
     pyarrow
+    thrift
   ];
 
   nativeCheckInputs = [
