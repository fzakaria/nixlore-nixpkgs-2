From: "Louis Bettens" <louis@bettens.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] chia: 1.7.0 -> 1.8.1
Date: Thu, 04 May 2023 09:08:34 +0000
Message-ID: <229854.patch.486d169958fe@nixpkgs.nixlore.dev>
In-Reply-To: <229854@nixpkgs.nixlore.dev>
References: <229854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229854/commits/486d169958fe0ee8bbf9ddac963f7e7a8086be14
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/chia/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/blockchains/chia/default.nix b/pkgs/applications/blockchains/chia/default.nix
index a07a0ea1e281..b8d956965d1e 100644
--- a/pkgs/applications/blockchains/chia/default.nix
+++ b/pkgs/applications/blockchains/chia/default.nix
@@ -6,14 +6,14 @@
 
 let chia = python3Packages.buildPythonApplication rec {
   pname = "chia";
-  version = "1.7.0";
+  version = "1.8.1";
 
   src = fetchFromGitHub {
     owner = "Chia-Network";
     repo = "chia-blockchain";
     rev = version;
     fetchSubmodules = true;
-    hash = "sha256-hsh2HHpm103JfUTPwk+8zIkhVrglIP8xMovFIibn8+g=";
+    hash = "sha256-3Ykhew8fZRL/HiDZkytECkGhWMuRQHTywwAsTUhK/9s=";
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
 
