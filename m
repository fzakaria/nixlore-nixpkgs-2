From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] python310Packages.ypy-websocket: relax aiofiles constraint
Date: Thu, 30 Mar 2023 08:58:36 +0000
Message-ID: <223891.patch.540441dbc3c3@nixpkgs.nixlore.dev>
In-Reply-To: <223891@nixpkgs.nixlore.dev>
References: <223891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223891/commits/540441dbc3c3b760263106fb6137ad9877c7ca9b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ypy-websocket/default.nix      | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ypy-websocket/default.nix b/pkgs/development/python-modules/ypy-websocket/default.nix
index ca5d5c695629..843c42b6283c 100644
--- a/pkgs/development/python-modules/ypy-websocket/default.nix
+++ b/pkgs/development/python-modules/ypy-websocket/default.nix
@@ -8,17 +8,17 @@
 , y-py
 , pytest-asyncio
 , pytestCheckHook
+, pythonRelaxDepsHook
 , websockets
 }:
 
 buildPythonPackage rec {
   pname = "ypy-websocket";
   version = "0.8.4";
+  format = "pyproject";
 
   disabled = pythonOlder "3.7";
 
-  format = "pyproject";
-
   src = fetchFromGitHub {
     owner = "y-crdt";
     repo = "ypy-websocket";
@@ -26,8 +26,13 @@ buildPythonPackage rec {
     hash = "sha256-jl2ciIA3enJRfPgcu96MZN+BmNL+bBet54AFDBy3seY=";
   };
 
+  pythonRelaxDeps = [
+    "aiofiles"
+  ];
+
   nativeBuildInputs = [
     hatchling
+    pythonRelaxDepsHook
   ];
 
   propagatedBuildInputs = [
@@ -36,7 +41,9 @@ buildPythonPackage rec {
     y-py
   ];
 
-  pythonImportsCheck = [ "ypy_websocket" ];
+  pythonImportsCheck = [
+    "ypy_websocket"
+  ];
 
   nativeCheckInputs = [
     pytest-asyncio
@@ -50,7 +57,7 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/y-crdt/ypy-websocket/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/y-crdt/ypy-websocket/blob/${version}/CHANGELOG.md";
     description = "WebSocket Connector for Ypy";
     homepage = "https://github.com/y-crdt/ypy-websocket";
     license = lib.licenses.mit;
