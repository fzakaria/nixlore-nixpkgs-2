From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.mkdocs-swagger-ui-tag: update disabled
Date: Wed, 26 Apr 2023 08:51:31 +0000
Message-ID: <228290.patch.c176f0a52de4@nixpkgs.nixlore.dev>
In-Reply-To: <228290@nixpkgs.nixlore.dev>
References: <228290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228290/commits/c176f0a52de467eabf0e2382d4b14d3f80d75486
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add format
---
 .../mkdocs-swagger-ui-tag/default.nix          | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs-swagger-ui-tag/default.nix b/pkgs/development/python-modules/mkdocs-swagger-ui-tag/default.nix
index 31168c5370cf..d4c3690b4765 100644
--- a/pkgs/development/python-modules/mkdocs-swagger-ui-tag/default.nix
+++ b/pkgs/development/python-modules/mkdocs-swagger-ui-tag/default.nix
@@ -1,8 +1,8 @@
-{ buildPythonPackage
+{ lib
+, buildPythonPackage
 , drawio-headless
 , fetchPypi
-, isPy3k
-, lib
+, pythonOlder
 , mkdocs
 , beautifulsoup4
 }:
@@ -10,17 +10,23 @@
 buildPythonPackage rec {
   pname = "mkdocs-swagger-ui-tag";
   version = "0.6.1";
+  format = "setuptools";
 
-  disabled = !isPy3k;
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-FBrAZ9MhPGPwJhVXslu5mvVIJ7gPDiCK/3EuPAq6RNw=";
   };
 
-  propagatedBuildInputs = [ mkdocs beautifulsoup4 ];
+  propagatedBuildInputs = [
+    mkdocs
+    beautifulsoup4
+  ];
 
-  pythonImportsCheck = [ "mkdocs_swagger_ui_tag" ];
+  pythonImportsCheck = [
+    "mkdocs_swagger_ui_tag"
+  ];
 
   meta = with lib; {
     description = "A MkDocs plugin supports for add Swagger UI in page";
