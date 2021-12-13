From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.aiopvapi: unstable-2021-09-27 -> 1.6.19
Date: Mon, 13 Dec 2021 01:47:45 +0000
Message-ID: <150496.patch.3a4c03b83e8a@nixpkgs.nixlore.dev>
In-Reply-To: <150496@nixpkgs.nixlore.dev>
References: <150496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150496/commits/3a4c03b83e8a2ba6684700ea126f672d319b0d48
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiopvapi/default.nix        | 18 ++++--------------
 1 file changed, 4 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/aiopvapi/default.nix b/pkgs/development/python-modules/aiopvapi/default.nix
index cbf7415ef9f5..3aa3116b0f5e 100644
--- a/pkgs/development/python-modules/aiopvapi/default.nix
+++ b/pkgs/development/python-modules/aiopvapi/default.nix
@@ -3,15 +3,13 @@
 , async-timeout
 , buildPythonPackage
 , fetchFromGitHub
-, fetchPypi
-, fetchpatch
 , pytestCheckHook
 , pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "aiopvapi";
-  version = "unstable-2021-09-27";
+  version = "1.6.19";
   format = "setuptools";
 
   disabled = pythonOlder "3.5";
@@ -19,19 +17,11 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "sander76";
     repo = "aio-powerview-api";
-    rev = "7b362e28a8ec8c9a53905879d8b519e03fd88e13";
-    sha256 = "sha256-7bZLCv9PEJr61vimw39m89w/rha3tQWM8TWMtfd8kjQ=";
+    # no tags on git, no sdist on pypi: https://github.com/sander76/aio-powerview-api/issues/12
+    rev = "89711e2a0cb4640eb458767d289dcfa3acafb10f";
+    sha256 = "18gbz9rcf183syvxvvhhl62af3b7463rlqxxs49w4m805hkvirdp";
   };
 
-  patches = [
-    (fetchpatch {
-      # Drop loop= kwarg from async_timeout and ClientSession calls
-      # https://github.com/sander76/aio-powerview-api/pull/13
-      url = "https://github.com/sander76/aio-powerview-api/commit/7be67268050fbbf7652ce5a020d2ff26f34d0b27.patch";
-      sha256 = "sha256-7QPwrMP1Sbrayg63YZJcRkVDAqcm6hqh0fuJdrUk5WY=";
-    })
-  ];
-
   propagatedBuildInputs = [
     aiohttp
     async-timeout
