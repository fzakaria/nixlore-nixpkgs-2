From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.scim2-filter-parser: 0.4.0 -> 0.5.0
Date: Fri, 03 Feb 2023 12:20:43 +0000
Message-ID: <214359.patch.40089e9ac133@nixpkgs.nixlore.dev>
In-Reply-To: <214359@nixpkgs.nixlore.dev>
References: <214359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214359/commits/40089e9ac13350355fd878cc156c13af4c510bad
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the build with `sly==0.5.0`.
---
 .../scim2-filter-parser/default.nix           | 46 +++++++++++++------
 1 file changed, 33 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/scim2-filter-parser/default.nix b/pkgs/development/python-modules/scim2-filter-parser/default.nix
index 821cba986980..9b140ae6fed5 100644
--- a/pkgs/development/python-modules/scim2-filter-parser/default.nix
+++ b/pkgs/development/python-modules/scim2-filter-parser/default.nix
@@ -1,38 +1,58 @@
-{ stdenv, lib, fetchFromGitHub, buildPythonPackage, unittestCheckHook
-, pytest-runner, django
-, sly }:
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, poetry-core
+, django
+, sly
+, mock
+, pytestCheckHook
+}:
 
 buildPythonPackage rec {
   pname = "scim2-filter-parser";
-  version = "0.4.0";
-  format = "setuptools";
+  version = "0.5.0";
+  format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "15five";
     repo = pname;
-    # gets rarely updated, we can then just replace the hash
     rev = "refs/tags/${version}";
-    hash = "sha256-ZemR5tn+T9WWgNB1FYrPJO6zh8g9zjobFZemi+MHkEE=";
+    hash = "sha256-QEPTYpWlRPWO6Evyt4zoqUST4ousF67GmiOpD7WUqcI=";
   };
 
+  nativeBuildInputs = [
+    poetry-core
+  ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace "poetry.masonry.api" "poetry.core.masonry.api"
+  '';
+
   propagatedBuildInputs = [
     sly
   ];
 
+  passthru.optional-dependencies = {
+    django-query = [
+      django
+    ];
+  };
+
   pythonImportsCheck = [
     "scim2_filter_parser"
   ];
 
   nativeCheckInputs = [
-    django
-    pytest-runner
-    unittestCheckHook
-  ];
+    mock
+    pytestCheckHook
+  ] ++ passthru.optional-dependencies.django-query;
 
   meta = with lib; {
     description = "A customizable parser/transpiler for SCIM2.0 filters";
-    homepage    = "https://github.com/15five/scim2-filter-parser";
-    license     = licenses.mit;
+    homepage = "https://github.com/15five/scim2-filter-parser";
+    changelog = "https://github.com/15five/scim2-filter-parser/blob/${version}/CHANGELOG.rst";
+    license = licenses.mit;
     maintainers = with maintainers; [ s1341 ];
   };
 }
