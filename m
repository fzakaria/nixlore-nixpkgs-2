From: "Sebastian Jordan" <sebastian.jordan.mail@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.black: Move optional deps to passthru
Date: Thu, 22 Sep 2022 17:11:28 +0000
Message-ID: <192462.patch.1897875dc0db@nixpkgs.nixlore.dev>
In-Reply-To: <192462@nixpkgs.nixlore.dev>
References: <192462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192462/commits/1897875dc0db4fbeaf4a10753ca5df43a8141421
X-GitHub-Login: seppeljordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/black/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/black/default.nix b/pkgs/development/python-modules/black/default.nix
index 61a93bf98655..f6600f392ed9 100644
--- a/pkgs/development/python-modules/black/default.nix
+++ b/pkgs/development/python-modules/black/default.nix
@@ -19,7 +19,6 @@
 , uvloop
 }:
 
-
 buildPythonPackage rec {
   pname = "black";
   version = "22.6.0";
@@ -37,7 +36,7 @@ buildPythonPackage rec {
   # Black starts a local server and needs to bind a local address.
   __darwinAllowLocalNetworking = true;
 
-  checkInputs = [ pytestCheckHook parameterized ];
+  checkInputs = [ pytestCheckHook parameterized aiohttp ];
 
   preCheck = ''
     export PATH="$PATH:$out/bin"
@@ -64,18 +63,20 @@ buildPythonPackage rec {
   doCheck = !(stdenv.isLinux && stdenv.isAarch64);
 
   propagatedBuildInputs = [
-    aiohttp
-    aiohttp-cors
     click
-    colorama
     mypy-extensions
     pathspec
     platformdirs
     tomli
-    uvloop
   ] ++ lib.optional (pythonOlder "3.8") typed-ast
   ++ lib.optional (pythonOlder "3.10") typing-extensions;
 
+  passthru.optional-dependencies = {
+    d = [ aiohttp aiohttp-cors ];
+    colorama = [ colorama ];
+    uvloop = [ uvloop ];
+  };
+
   meta = with lib; {
     description = "The uncompromising Python code formatter";
     homepage = "https://github.com/psf/black";
