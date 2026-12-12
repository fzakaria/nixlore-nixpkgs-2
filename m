From: "MJ Moriarity" <matt@mattmoriarity.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.brei: 0.2.4 -> 0.3.3
Date: Sat, 12 Dec 2026 23:10:07 +0000
Message-ID: <601583.patch.d22924717e06@nixpkgs.nixlore.dev>
In-Reply-To: <601583@nixpkgs.nixlore.dev>
References: <601583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601583/commits/d22924717e062f8474da8c4692dda7975eec70c4
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/brei/default.nix           | 23 ++++++++-----------
 1 file changed, 10 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/brei/default.nix b/pkgs/development/python-modules/brei/default.nix
index 733899f54d07..b9fd2b215c4e 100644
--- a/pkgs/development/python-modules/brei/default.nix
+++ b/pkgs/development/python-modules/brei/default.nix
@@ -2,10 +2,11 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  poetry-core,
-  argh,
+  hatchling,
+  click,
+  msgspec,
   rich,
-  rich-argparse,
+  rich-click,
   pytestCheckHook,
   hypothesis,
   pytest-asyncio,
@@ -14,22 +15,23 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "brei";
-  version = "0.2.4";
+  version = "0.3.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "entangled";
     repo = "brei";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6AwveNt+HUc/lRjKhdoxGLee8AqzIUePHfEK46nLuJY=";
+    hash = "sha256-VyIv0MP9RtikBDg50mZKcz7qfRotYIV9jsCV5WsQtrM=";
   };
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
   dependencies = [
-    argh
+    click
+    msgspec
     rich
-    rich-argparse
+    rich-click
   ];
 
   nativeCheckInputs = [
@@ -39,11 +41,6 @@ buildPythonPackage (finalAttrs: {
     pytest-timeout
   ];
 
-  pythonRelaxDeps = [
-    "argh"
-    "rich"
-  ];
-
   pythonImportsCheck = [
     "brei"
   ];
