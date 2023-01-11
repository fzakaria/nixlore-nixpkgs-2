From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qmk: Use pep517 based setuptools build
Date: Wed, 11 Jan 2023 17:26:15 +0000
Message-ID: <210235.patch.11568e033cd0@nixpkgs.nixlore.dev>
In-Reply-To: <210235@nixpkgs.nixlore.dev>
References: <210235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210235/commits/11568e033cd084bd7be1e4401bdf6d4c3174281c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prune dependencies, drop postConfigure hack.
---
 pkgs/tools/misc/qmk/default.nix | 18 +++---------------
 1 file changed, 3 insertions(+), 15 deletions(-)

diff --git a/pkgs/tools/misc/qmk/default.nix b/pkgs/tools/misc/qmk/default.nix
index 144038f60f41..2c5403d4a144 100644
--- a/pkgs/tools/misc/qmk/default.nix
+++ b/pkgs/tools/misc/qmk/default.nix
@@ -12,22 +12,18 @@
 python3.pkgs.buildPythonApplication rec {
   pname = "qmk";
   version = "1.1.1";
+  format = "pyproject";
 
   src = python3.pkgs.fetchPypi {
     inherit pname version;
-    sha256 = "sha256-3QKOCevNYfi9+MuCkp36/A4AfZelo4A7RYGbRkF3Mmk=";
+    hash = "sha256-3QKOCevNYfi9+MuCkp36/A4AfZelo4A7RYGbRkF3Mmk=";
   };
 
   nativeBuildInputs = with python3.pkgs; [
-    nose2
-    setuptools-scm
-    yapf
+    setuptools
   ];
 
   propagatedBuildInputs = with python3.pkgs; [
-    appdirs
-    argcomplete
-    colorama
     dotty-dict
     hid
     hjson
@@ -50,14 +46,6 @@ python3.pkgs.buildPythonApplication rec {
     pkgsCross.avr.libcCross
   ];
 
-  # buildPythonApplication requires setup.py; the setup.py file crafted below
-  # acts as a wrapper to setup.cfg
-  postConfigure = ''
-    touch setup.py
-    echo "from setuptools import setup" >> setup.py
-    echo "setup()" >> setup.py
-  '';
-
   # no tests implemented
   doCheck = false;
 
