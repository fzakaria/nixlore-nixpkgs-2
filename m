From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] python310Packages.responses: 0.21.0 -> 0.22.0
Date: Sat, 10 Dec 2022 09:52:06 +0000
Message-ID: <205430.patch.c2068e0fff4d@nixpkgs.nixlore.dev>
In-Reply-To: <205430@nixpkgs.nixlore.dev>
References: <205430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205430/commits/c2068e0fff4d10a63ea46ee2db5917de8b9f7095
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/responses/default.nix       | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/responses/default.nix b/pkgs/development/python-modules/responses/default.nix
index 21e3dd38cdb8..15a538cbf3b7 100644
--- a/pkgs/development/python-modules/responses/default.nix
+++ b/pkgs/development/python-modules/responses/default.nix
@@ -1,16 +1,20 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, pytest-localserver
+, pytest-asyncio
+, pytest-httpserver
 , pytestCheckHook
 , pythonOlder
 , requests
+, toml
+, types-toml
+, typing-extensions
 , urllib3
 }:
 
 buildPythonPackage rec {
   pname = "responses";
-  version = "0.21.0";
+  version = "0.22.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -21,16 +25,22 @@ buildPythonPackage rec {
     owner = "getsentry";
     repo = pname;
     rev = version;
-    hash = "sha256-qYohrXrQkUBPo7yC+ZOwidDaCg/2nteXKAOCUvR4k2Q=";
+    hash = "sha256-VOIpowxPvYmufnj9MM/vMtZQDIOxorAhMCNK0fX/j1U=";
   };
 
   propagatedBuildInputs = [
     requests
+    toml
+    types-toml
     urllib3
+  ]  ++ lib.optionals (pythonOlder "3.8") [
+    typing-extensions
   ];
 
+
   checkInputs = [
-    pytest-localserver
+    pytest-asyncio
+    pytest-httpserver
     pytestCheckHook
   ];
 
