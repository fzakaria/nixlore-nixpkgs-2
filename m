From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] spyder: 5.4.2 -> 5.4.5
Date: Mon, 07 Aug 2023 14:54:37 +0000
Message-ID: <247752.patch.aebf0589bdee@nixpkgs.nixlore.dev>
In-Reply-To: <247752@nixpkgs.nixlore.dev>
References: <247752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247752/commits/aebf0589bdee4d622773e927486c90b0d82003c3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/spyder/default.nix         | 14 ++++-------
 .../spyder/dont-clear-pythonpath.patch        | 24 -------------------
 2 files changed, 4 insertions(+), 34 deletions(-)
 delete mode 100644 pkgs/development/python-modules/spyder/dont-clear-pythonpath.patch

diff --git a/pkgs/development/python-modules/spyder/default.nix b/pkgs/development/python-modules/spyder/default.nix
index c1de80fc5161..aa2412b344d6 100644
--- a/pkgs/development/python-modules/spyder/default.nix
+++ b/pkgs/development/python-modules/spyder/default.nix
@@ -7,19 +7,16 @@
 , cloudpickle
 , cookiecutter
 , diff-match-patch
-, flake8
 , intervaltree
 , jedi
 , jellyfish
 , keyring
 , matplotlib
-, mccabe
 , nbconvert
 , numpy
 , numpydoc
 , psutil
 , pygments
-, pylint
 , pylint-venv
 , pyls-spyder
 , pyopengl
@@ -28,7 +25,6 @@
 , python-lsp-server
 , pyxdg
 , pyzmq
-, pycodestyle
 , qdarkstyle
 , qstylizer
 , qtawesome
@@ -41,24 +37,21 @@
 , textdistance
 , three-merge
 , watchdog
+, yapf
 }:
 
 buildPythonPackage rec {
   pname = "spyder";
-  version = "5.4.2";
+  version = "5.4.5";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-L8zgT7M7N+P5/9FQgf6ab7afUQXC1afzwUjAp6yKxC8=";
+    hash = "sha256-/9p/8avjy1c3Dwos9Byx03kfVrRofVQus+Ae5beFnmo=";
   };
 
-  patches = [
-    ./dont-clear-pythonpath.patch
-  ];
-
   nativeBuildInputs = [
     pyqtwebengine.wrapQtAppsHook
   ];
@@ -99,6 +92,7 @@ buildPythonPackage rec {
     textdistance
     three-merge
     watchdog
+    yapf
   ] ++ python-lsp-server.optional-dependencies.all;
 
   # There is no test for spyder
diff --git a/pkgs/development/python-modules/spyder/dont-clear-pythonpath.patch b/pkgs/development/python-modules/spyder/dont-clear-pythonpath.patch
deleted file mode 100644
index cb2a37930715..000000000000
--- a/pkgs/development/python-modules/spyder/dont-clear-pythonpath.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-Don't remove sys.path entries that come from PYTHONPATH, or else the app cannot
-be used in Nixpkgs.
-
-Author: Bjørn Forsman <bjorn.forsman@gmail.com>
-diff -uNr spyder-5.4.0.orig/spyder/app/start.py spyder-5.4.0/spyder/app/start.py
---- spyder-5.4.0.orig/spyder/app/start.py	2022-08-30 02:02:28.000000000 +0200
-+++ spyder-5.4.0/spyder/app/start.py	2023-01-02 11:38:28.138744879 +0100
-@@ -6,16 +6,8 @@
- # (see spyder/__init__.py for details)
- # -----------------------------------------------------------------------------
- 
--# Remove PYTHONPATH paths from sys.path before other imports to protect against
--# shadowed standard libraries.
- import os
- import sys
--if os.environ.get('PYTHONPATH'):
--    for path in os.environ['PYTHONPATH'].split(os.pathsep):
--        try:
--            sys.path.remove(path.rstrip(os.sep))
--        except ValueError:
--            pass
- 
- # Standard library imports
- import ctypes
