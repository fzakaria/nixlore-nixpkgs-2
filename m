From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python310Packages.cupy: disable on unsupported Python releases
Date: Sat, 21 Jan 2023 03:53:21 +0000
Message-ID: <211870.patch.091ed1dd014a@nixpkgs.nixlore.dev>
In-Reply-To: <211870@nixpkgs.nixlore.dev>
References: <211870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211870/commits/091ed1dd014aea82bb8b752b2daea424063f43e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cupy/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cupy/default.nix b/pkgs/development/python-modules/cupy/default.nix
index 56e7bf59519b..b739ae865473 100644
--- a/pkgs/development/python-modules/cupy/default.nix
+++ b/pkgs/development/python-modules/cupy/default.nix
@@ -1,17 +1,16 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, isPy3k
 , cython
 , fastrlock
 , numpy
-, six
 , wheel
 , pytestCheckHook
 , mock
 , setuptools
 , cudaPackages
 , addOpenGLRunpath
+, pythonOlder
 }:
 
 let
@@ -19,7 +18,8 @@ let
 in buildPythonPackage rec {
   pname = "cupy";
   version = "11.5.0";
-  disabled = !isPy3k;
+ 
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
@@ -51,7 +51,6 @@ in buildPythonPackage rec {
     nccl
     fastrlock
     numpy
-    six
     setuptools
     wheel
   ];
