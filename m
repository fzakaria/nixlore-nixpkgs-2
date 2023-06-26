From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pypy3Packages.babel: fix build
Date: Mon, 26 Jun 2023 23:05:40 +0000
Message-ID: <240016.patch.23231e2cf8a5@nixpkgs.nixlore.dev>
In-Reply-To: <240016@nixpkgs.nixlore.dev>
References: <240016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240016/commits/23231e2cf8a587b557cedbc5e1a08ebaa1d27095
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

babel> <frozen importlib._bootstrap>:1007:
babel> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
babel>
babel> name = 'tzdata', import_ = <function _gcd_import at 0x00007ffff797fa00>
babel>
babel> >   ???
babel> E   ModuleNotFoundError: No module named 'tzdata'
babel>
babel> <frozen importlib._bootstrap>:984: ModuleNotFoundError
babel>
babel> During handling of the above exception, another exception occurred:
---
 pkgs/development/python-modules/babel/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/babel/default.nix b/pkgs/development/python-modules/babel/default.nix
index 1393a7084e1f..e4590daa631f 100644
--- a/pkgs/development/python-modules/babel/default.nix
+++ b/pkgs/development/python-modules/babel/default.nix
@@ -1,8 +1,10 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, isPyPy
 , pythonAtLeast
 , pythonOlder
+, tzdata
 
 # tests
 , freezegun
@@ -31,11 +33,12 @@ buildPythonPackage rec {
   doCheck = pythonAtLeast "3.9";
 
   nativeCheckInputs = [
-    # via setup.py
     freezegun
     pytestCheckHook
-    # via tox.ini
+    # https://github.com/python-babel/babel/issues/988#issuecomment-1521765563
     pytz
+  ] ++ lib.optionals isPyPy [
+    tzdata
   ];
 
   disabledTests = [
