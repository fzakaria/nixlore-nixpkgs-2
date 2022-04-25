From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.limits: remove extra requirements
Date: Mon, 25 Apr 2022 22:09:14 +0000
Message-ID: <170334.patch.1c4be4e27174@nixpkgs.nixlore.dev>
In-Reply-To: <170334@nixpkgs.nixlore.dev>
References: <170334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170334/commits/1c4be4e27174812a00531521adeb323a414d31ee
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/limits/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/limits/default.nix b/pkgs/development/python-modules/limits/default.nix
index 451bcb4466a1..e99c23a79f4f 100644
--- a/pkgs/development/python-modules/limits/default.nix
+++ b/pkgs/development/python-modules/limits/default.nix
@@ -1,7 +1,9 @@
 { lib
 , buildPythonPackage
+, deprecated
 , fetchFromGitHub
 , hiro
+, packaging
 , pymemcache
 , pymongo
 , pytest-asyncio
@@ -10,6 +12,7 @@
 , pythonOlder
 , redis
 , setuptools
+, typing-extensions
 }:
 
 buildPythonPackage rec {
@@ -27,17 +30,20 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [
+    deprecated
+    packaging
     setuptools
-    redis
-    pymemcache
-    pymongo
+    typing-extensions
   ];
 
   checkInputs = [
     hiro
+    pymemcache
+    pymongo
     pytest-asyncio
     pytest-lazy-fixture
     pytestCheckHook
+    redis
   ];
 
   postPatch = ''
