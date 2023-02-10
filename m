From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python311Packages.aiocache: update meta
Date: Fri, 10 Feb 2023 22:08:55 +0000
Message-ID: <215739.patch.35a23cf4e9a4@nixpkgs.nixlore.dev>
In-Reply-To: <215739@nixpkgs.nixlore.dev>
References: <215739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215739/commits/35a23cf4e9a4ad16ca7913f1c8023121c8a43b1b
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- disable on unsupported Python releases
---
 .../python-modules/aiocache/default.nix          | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aiocache/default.nix b/pkgs/development/python-modules/aiocache/default.nix
index 7ca49b495f1c..b96d97ee409a 100644
--- a/pkgs/development/python-modules/aiocache/default.nix
+++ b/pkgs/development/python-modules/aiocache/default.nix
@@ -3,17 +3,21 @@
 , buildPythonPackage
 , fetchFromGitHub
 , msgpack
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "aiocache";
   version = "0.12.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "aio-libs";
     repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-jNfU5jT2xLgwVeVp8jXrQ6QQuUDwMOxf+hZ7VFsMFpM=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-jNfU5jT2xLgwVeVp8jXrQ6QQuUDwMOxf+hZ7VFsMFpM=";
   };
 
   propagatedBuildInputs = [
@@ -23,11 +27,15 @@ buildPythonPackage rec {
 
   # aiomcache would be required but last release was in 2017
   doCheck = false;
-  pythonImportsCheck = [ "aiocache" ];
+
+  pythonImportsCheck = [
+    "aiocache"
+  ];
 
   meta = with lib; {
     description = "Python API Rate Limit Decorator";
-    homepage = "https://github.com/tomasbasham/ratelimit";
+    homepage = "https://github.com/aio-libs/aiocache";
+    changelog = "https://github.com/aio-libs/aiocache/releases/tag/v${version}";
     license = with licenses; [ bsd3 ];
     maintainers = with maintainers; [ fab ];
   };
