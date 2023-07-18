From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.shap: 0.42.0 -> 0.42.1
Date: Tue, 18 Jul 2023 02:09:58 +0000
Message-ID: <244092.patch.54b42700a55c@nixpkgs.nixlore.dev>
In-Reply-To: <244092@nixpkgs.nixlore.dev>
References: <244092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244092/commits/54b42700a55ca197a344853636059ae8cebb5f38
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/slundberg/shap/compare/refs/tags/v0.42.0...v0.42.1

Changelog: https://github.com/slundberg/shap/releases/tag/v0.42.1
---
 pkgs/development/python-modules/shap/default.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/shap/default.nix b/pkgs/development/python-modules/shap/default.nix
index 9284d645215b..9d0cf10338ba 100644
--- a/pkgs/development/python-modules/shap/default.nix
+++ b/pkgs/development/python-modules/shap/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, fetchpatch
 , pytestCheckHook
 , pythonOlder
 , writeText
@@ -30,7 +29,7 @@
 
 buildPythonPackage rec {
   pname = "shap";
-  version = "0.42.0";
+  version = "0.42.1";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -39,17 +38,9 @@ buildPythonPackage rec {
     owner = "slundberg";
     repo = "shap";
     rev = "refs/tags/v${version}";
-    hash = "sha256-VGlswr9ywHk4oKSmmAzEC7+E0V2XEFlg19zXVktUdhc=";
+    hash = "sha256-Ezq6WS6QnoM5uEfo2DgDAEo1HkQ1KjmfgIyVWh3RM94=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "fix-circular-import-error.patch";
-      url = "https://github.com/slundberg/shap/commit/ce118526b19b4a206cf8b496c2cd2b215ef7a91b.patch";
-      hash = "sha256-n2yFjFgc2VSFKb4ZJx775HblULWfnQSEnqjfPa8AOt0=";
-    })
-  ];
-
   nativeBuildInputs = [
     setuptools
   ];
