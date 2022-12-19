From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python310Packages.python-socketio: 5.7.1 -> 5.7.2
Date: Mon, 19 Dec 2022 09:14:33 +0000
Message-ID: <206825.patch.fba6c4a986e7@nixpkgs.nixlore.dev>
In-Reply-To: <206825@nixpkgs.nixlore.dev>
References: <206825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206825/commits/fba6c4a986e73eedcfc247bc4fdc1ff9ee5e5999
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/miguelgrinberg/python-socketio/compare/v5.7.1...v5.7.2

Changelog: https://github.com/miguelgrinberg/python-socketio/blob/v5.7.2/CHANGES.md
---
 .../python-modules/python-socketio/default.nix  | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/python-socketio/default.nix b/pkgs/development/python-modules/python-socketio/default.nix
index 980e62428aff..99cbce9ae1c3 100644
--- a/pkgs/development/python-modules/python-socketio/default.nix
+++ b/pkgs/development/python-modules/python-socketio/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "python-socketio";
-  version = "5.7.1";
+  version = "5.7.2";
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
@@ -23,17 +23,24 @@ buildPythonPackage rec {
     owner = "miguelgrinberg";
     repo = "python-socketio";
     rev = "v${version}";
-    hash = "sha256-KVaBSBWLeFJYiNJYTwoExExUmUaeNJ40c/WTgTc2Y/w=";
+    hash = "sha256-mSFs/k+3Lp5w4WdOLKj65kOA5b+Nc1uuksVmeeqV58E=";
   };
 
   propagatedBuildInputs = [
-    aiohttp
     bidict
     python-engineio
-    requests
-    websocket-client
   ];
 
+  passthru.optional-dependencies = {
+    client = [
+      requests
+      websocket-client
+    ];
+    asyncio_client = [
+      aiohttp
+    ];
+  };
+
   checkInputs = [
     mock
     msgpack
