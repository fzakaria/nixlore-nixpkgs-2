From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.langchain: 0.0.166 -> 0.0.168
Date: Sun, 14 May 2023 09:16:39 +0000
Message-ID: <231815.patch.ddc23e26454f@nixpkgs.nixlore.dev>
In-Reply-To: <231815@nixpkgs.nixlore.dev>
References: <231815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231815/commits/ddc23e26454f135a669a2d7147a7597fbec59061
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hwchase17/langchain/compare/refs/tags/v0.0.166...v0.0.168

Changelog: https://github.com/hwchase17/langchain/releases/tag/v0.0.168
---
 pkgs/development/python-modules/langchain/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/langchain/default.nix b/pkgs/development/python-modules/langchain/default.nix
index a8b68bca3f99..8404f8a8eaca 100644
--- a/pkgs/development/python-modules/langchain/default.nix
+++ b/pkgs/development/python-modules/langchain/default.nix
@@ -53,6 +53,8 @@
 , lark
 , jq
 , protobuf
+, steamship
+, pdfminer-six
   # test dependencies
 , pytest-vcr
 , pytest-asyncio
@@ -67,7 +69,7 @@
 
 buildPythonPackage rec {
   pname = "langchain";
-  version = "0.0.166";
+  version = "0.0.168";
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
@@ -76,7 +78,7 @@ buildPythonPackage rec {
     owner = "hwchase17";
     repo = "langchain";
     rev = "refs/tags/v${version}";
-    hash = "sha256-i6CvboYZigky49a7X8RuQH2EfcucJPtEtFEzZxaNJG8=";
+    hash = "sha256-2L5yFkXr6dioEP1QAMXWX6x+IRbGUIW3cxLLxJJjkMI=";
   };
 
   postPatch = ''
@@ -194,6 +196,8 @@ buildPythonPackage rec {
       # docarray
       protobuf
       # hnswlib
+      steamship
+      pdfminer-six
     ];
   };
 
@@ -210,7 +214,7 @@ buildPythonPackage rec {
 
   pytestFlagsArray = [
     # integration_tests have many network, db access and require `OPENAI_API_KEY`, etc.
-    "--ignore=tests/integration_tests"
+    "tests/unit_tests"
   ];
 
   disabledTests = [
