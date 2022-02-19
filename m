From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.nvchecker: update ordering
Date: Sat, 19 Feb 2022 01:52:17 +0000
Message-ID: <160818.patch.67fc717eb818@nixpkgs.nixlore.dev>
In-Reply-To: <160818@nixpkgs.nixlore.dev>
References: <160818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160818/commits/67fc717eb818a209c68876fe8836ec279488a825
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nvchecker/default.nix      | 40 +++++++++----------
 1 file changed, 20 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/nvchecker/default.nix b/pkgs/development/python-modules/nvchecker/default.nix
index fbdc730f7145..d4d9cf1811e0 100644
--- a/pkgs/development/python-modules/nvchecker/default.nix
+++ b/pkgs/development/python-modules/nvchecker/default.nix
@@ -1,21 +1,21 @@
 { lib
+, aiohttp
+, appdirs
 , buildPythonPackage
+, docutils
 , fetchFromGitHub
-, pythonOlder
+, flaky
+, installShellFiles
+, packaging
+, pycurl
+, pytest-asyncio
+, pytest-httpbin
 , pytestCheckHook
+, pythonOlder
 , setuptools
-, packaging
-, tomli
 , structlog
-, appdirs
-, pytest-asyncio
-, flaky
+, tomli
 , tornado
-, pycurl
-, aiohttp
-, pytest-httpbin
-, docutils
-, installShellFiles
 }:
 
 buildPythonPackage rec {
@@ -33,26 +33,26 @@ buildPythonPackage rec {
   };
 
   nativeBuildInputs = [
-    installShellFiles
     docutils
+    installShellFiles
   ];
-  
+
   propagatedBuildInputs = [
-    setuptools
+    aiohttp
+    appdirs
     packaging
-    tomli
+    pycurl
+    setuptools
     structlog
-    appdirs
+    tomli
     tornado
-    pycurl
-    aiohttp
   ];
 
   checkInputs = [
-    pytestCheckHook
-    pytest-asyncio
     flaky
+    pytest-asyncio
     pytest-httpbin
+    pytestCheckHook
   ];
 
   postBuild = ''
