From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.pytelegrambotapi: switch to pytestCheckHook
Date: Sat, 21 Jan 2023 11:28:47 +0000
Message-ID: <211909.patch.6357cce27da6@nixpkgs.nixlore.dev>
In-Reply-To: <211909@nixpkgs.nixlore.dev>
References: <211909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211909/commits/6357cce27da6fcdbb08573385b63f19770684210
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add optional-dependencies
- normalize pname
- add changelog to meta
---
 .../pyTelegramBotAPI/default.nix              | 70 ++++++++++++++++---
 1 file changed, 60 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/pyTelegramBotAPI/default.nix b/pkgs/development/python-modules/pyTelegramBotAPI/default.nix
index 73cbce9161a9..006d42fc7c68 100644
--- a/pkgs/development/python-modules/pyTelegramBotAPI/default.nix
+++ b/pkgs/development/python-modules/pyTelegramBotAPI/default.nix
@@ -1,37 +1,87 @@
 { lib
-, buildPythonPackage
-, fetchPypi
 , aiohttp
-, requests
+, aioredis
+, buildPythonPackage
+, coloredlogs
 , fastapi
+, fetchFromGitHub
+, pillow
+, psutil
+, pytestCheckHook
 , pythonOlder
+, redis
+, requests
+, ujson
+, uvicorn
+, watchdog
 }:
 
 buildPythonPackage rec {
-  pname = "pyTelegramBotAPI";
+  pname = "pytelegrambotapi";
   version = "4.8.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-6nfpXzq2yCVDK8pAuWzAVzr0pKn5VHqb3UH9VXhSHJ0=";
+  src = fetchFromGitHub {
+    owner = "eternnoir";
+    repo = "pyTelegramBotAPI";
+    rev = "refs/tags/${version}";
+    hash = "sha256-BzCFhN/4EtmoOTdQ8faa4hV5sJIuGueeKeb//z2Roig=";
   };
 
   propagatedBuildInputs = [
-    aiohttp
     requests
-    fastapi
+
   ];
 
+  passthru.optional-dependencies = {
+    json = [
+      ujson
+    ];
+    PIL = [
+      pillow
+    ];
+    redis = [
+      redis
+    ];
+    aioredis = [
+      aioredis
+    ];
+    aiohttp = [
+      aiohttp
+    ];
+    fastapi = [
+      fastapi
+    ];
+    uvicorn = [
+      uvicorn
+    ];
+    psutil = [
+      psutil
+    ];
+    coloredlogs = [
+      coloredlogs
+    ];
+    watchdog = [
+      watchdog
+    ];
+  };
+
+  checkInputs = [
+    pytestCheckHook
+    requests
+  ] ++ passthru.optional-dependencies.watchdog
+  ++ passthru.optional-dependencies.aiohttp;
+
   pythonImportsCheck = [
     "telebot"
   ];
 
   meta = with lib; {
+    description = "Python implementation for the Telegram Bot API";
     homepage = "https://github.com/eternnoir/pyTelegramBotAPI";
-    description = "A simple, but extensible Python implementation for the Telegram Bot API";
+    changelog = "https://github.com/eternnoir/pyTelegramBotAPI/releases/tag/${version}";
     license = licenses.gpl2Only;
     maintainers = with maintainers; [ das_j ];
   };
