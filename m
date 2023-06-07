From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.langchain: 0.0.188 -> 0.0.193
Date: Wed, 07 Jun 2023 16:49:13 +0000
Message-ID: <236479.patch.30ac3090b347@nixpkgs.nixlore.dev>
In-Reply-To: <236479@nixpkgs.nixlore.dev>
References: <236479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236479/commits/30ac3090b347249128af77f6087747ec61d73bca
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hwchase17/langchain/compare/refs/tags/v0.0.188...v0.0.193

Changelog: https://github.com/hwchase17/langchain/releases/tag/v0.0.193
---
 .../development/python-modules/langchain/default.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain/default.nix b/pkgs/development/python-modules/langchain/default.nix
index 9dee63430512..3a1b6dcb3357 100644
--- a/pkgs/development/python-modules/langchain/default.nix
+++ b/pkgs/development/python-modules/langchain/default.nix
@@ -59,6 +59,7 @@
 , chardet
 , requests-toolbelt
 , neo4j
+, langchainplus-sdk
   # test dependencies
 , pytest-vcr
 , pytest-asyncio
@@ -70,11 +71,12 @@
 , responses
 , pexpect
 , pytestCheckHook
+, pythonRelaxDepsHook
 }:
 
 buildPythonPackage rec {
   pname = "langchain";
-  version = "0.0.188";
+  version = "0.0.193";
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
@@ -83,7 +85,7 @@ buildPythonPackage rec {
     owner = "hwchase17";
     repo = "langchain";
     rev = "refs/tags/v${version}";
-    hash = "sha256-hf0pfWPXdutUKDzt56Uc0Q02TzScLAegQZ2gdR2IM/c=";
+    hash = "sha256-Qg6kFFPOk+XpLzEl3YSI9I4fPq9KB4UtQf9Khgut7FE=";
   };
 
   postPatch = ''
@@ -95,6 +97,7 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     poetry-core
+    pythonRelaxDepsHook
   ];
 
   buildInputs = [
@@ -215,9 +218,14 @@ buildPythonPackage rec {
       # azure-ai-formrecognizer
       # azure-ai-vision
       # azure-cognitiveservices-speech
+      langchainplus-sdk
     ];
   };
 
+  pythonRelaxDeps = [
+    "langchainplus-sdk"
+  ];
+
   nativeCheckInputs = [
     pytestCheckHook
     pytest-vcr
