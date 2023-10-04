From: "Maksym Balatsko" <maksym.balatsko-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiohue: 4.6.2 -> 4.7.0
Date: Wed, 04 Oct 2023 14:57:19 +0000
Message-ID: <259010.patch.39268ca26dad@nixpkgs.nixlore.dev>
In-Reply-To: <259010@nixpkgs.nixlore.dev>
References: <259010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259010/commits/39268ca26dad237d4dfd442cbf9e4ceb7846b5ee
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-libs/aiohue/compare/refs/tags/4.6.2...4.7.0

Changelog: https://github.com/home-assistant-libs/aiohue/releases/tag/4.7.0
---
 .../development/python-modules/aiohue/default.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/aiohue/default.nix b/pkgs/development/python-modules/aiohue/default.nix
index efd590e7e827..f3de14ffa402 100644
--- a/pkgs/development/python-modules/aiohue/default.nix
+++ b/pkgs/development/python-modules/aiohue/default.nix
@@ -6,12 +6,15 @@
 , fetchFromGitHub
 , pytestCheckHook
 , pythonOlder
+, setuptools
+, pytest-asyncio
+, pytest-aiohttp
 }:
 
 buildPythonPackage rec {
   pname = "aiohue";
-  version = "4.6.2";
-  format = "setuptools";
+  version = "4.7.0";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
@@ -19,9 +22,13 @@ buildPythonPackage rec {
     owner = "home-assistant-libs";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-DzslGfKwsXXWWhbTb0apJCsnNdnUe7AbvrRT8ZnPbVU=";
+    hash = "sha256-t48rUPAM0XpbDreCwHU/smoyhPtxhwrpDkb1170GkQM=";
   };
 
+  nativeBuildInputs = [
+    setuptools
+  ];
+
   propagatedBuildInputs = [
     awesomeversion
     aiohttp
@@ -30,6 +37,8 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
+    pytest-asyncio
+    pytest-aiohttp
   ];
 
   pythonImportsCheck = [
