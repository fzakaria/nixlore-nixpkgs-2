From: "Louis Bettens" <louis@bettens.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] chia: 1.7.0 -> 2.0.1
Date: Sat, 02 Sep 2023 09:26:07 +0000
Message-ID: <252913.patch.cbac543b07aa@nixpkgs.nixlore.dev>
In-Reply-To: <252913@nixpkgs.nixlore.dev>
References: <252913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252913/commits/cbac543b07aafc18e32878bc261a32bb445243d6
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/chia/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/blockchains/chia/default.nix b/pkgs/applications/blockchains/chia/default.nix
index a07a0ea1e2814..698651063438c 100644
--- a/pkgs/applications/blockchains/chia/default.nix
+++ b/pkgs/applications/blockchains/chia/default.nix
@@ -6,14 +6,14 @@
 
 let chia = python3Packages.buildPythonApplication rec {
   pname = "chia";
-  version = "1.7.0";
+  version = "2.0.1";
 
   src = fetchFromGitHub {
     owner = "Chia-Network";
     repo = "chia-blockchain";
     rev = version;
     fetchSubmodules = true;
-    hash = "sha256-hsh2HHpm103JfUTPwk+8zIkhVrglIP8xMovFIibn8+g=";
+    hash = "sha256-+diKQAg3UG2GMCUOywSjA5hxn0UDbpwvL8e+GXoVHto=";
   };
 
   postPatch = ''
@@ -34,7 +34,9 @@ let chia = python3Packages.buildPythonApplication rec {
     aiofiles
     aiohttp
     aiosqlite
+    anyio
     bitstring
+    boto3
     blspy
     chiapos
     chiavdf
@@ -64,7 +66,7 @@ let chia = python3Packages.buildPythonApplication rec {
     zstd
   ];
 
-  nativeCheckInputs = with python3Packages; [
+  checkInputs = with python3Packages; [
     pytestCheckHook
   ];
 
