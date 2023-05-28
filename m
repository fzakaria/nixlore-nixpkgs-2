From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.trio-websocket: 0.9.2 -> 0.10.2
Date: Sun, 28 May 2023 20:24:33 +0000
Message-ID: <234682.patch.299739821b0e@nixpkgs.nixlore.dev>
In-Reply-To: <234682@nixpkgs.nixlore.dev>
References: <234682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234682/commits/299739821b0ed29dbd40c7b06c8bf47d7a94268d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the build on Python 3.11.

https://github.com/HyperionGray/trio-websocket/blob/0.10.2/CHANGELOG.md
https://github.com/HyperionGray/trio-websocket/compare/0.9.2...0.10.2
(cherry picked from commit 1b130c8ababc2db6e8f4ae18b37c9b1601f13e6c)
---
 .../python-modules/trio-websocket/default.nix         | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/trio-websocket/default.nix b/pkgs/development/python-modules/trio-websocket/default.nix
index c499812dd0b7..362cefdde16e 100644
--- a/pkgs/development/python-modules/trio-websocket/default.nix
+++ b/pkgs/development/python-modules/trio-websocket/default.nix
@@ -1,7 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, async_generator
+, exceptiongroup
 , pytest-trio
 , pytestCheckHook
 , trio
@@ -11,17 +11,18 @@
 
 buildPythonPackage rec {
   pname = "trio-websocket";
-  version = "0.9.2";
+  version = "0.10.2";
+  format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "HyperionGray";
     repo = "trio-websocket";
     rev = version;
-    hash = "sha256-8VrpI/pk5IhEvqzo036cnIbJ1Hu3UfQ6GHTNkNJUYvo=";
+    hash = "sha256-djoTxkIKY52l+WnxL1FwlqrU/zvsLVkPUAHn9BxJ45k=";
   };
 
   propagatedBuildInputs = [
-    async_generator
+    exceptiongroup
     trio
     wsproto
   ];
@@ -35,7 +36,9 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "trio_websocket" ];
 
   meta = with lib; {
+    changelog = "https://github.com/HyperionGray/trio-websocket/blob/${version}/CHANGELOG.md";
     description = "WebSocket client and server implementation for Python Trio";
+    homepage = "https://github.com/HyperionGray/trio-websocket";
     license = licenses.mit;
     maintainers = with maintainers; [ SuperSandro2000 ];
   };
