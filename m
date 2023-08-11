From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] python3.pkgs.flit-core: remove passthru tests (#245671)
Date: Fri, 11 Aug 2023 08:42:42 +0000
Message-ID: <248496.patch.decf1f8d738b@nixpkgs.nixlore.dev>
In-Reply-To: <248496@nixpkgs.nixlore.dev>
References: <248496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248496/commits/decf1f8d738b37b71162f7b17731f666ffc6cc60
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These tests are run as part of building the "flit" application. There
are no flit-core specific tests.
---
 .../python-modules/flit-core/default.nix      | 18 ++-------------
 .../python-modules/flit-core/tests.nix        | 22 -------------------
 2 files changed, 2 insertions(+), 38 deletions(-)
 delete mode 100644 pkgs/development/python-modules/flit-core/tests.nix

diff --git a/pkgs/development/python-modules/flit-core/default.nix b/pkgs/development/python-modules/flit-core/default.nix
index c81a8567de2f..16c15e4249cb 100644
--- a/pkgs/development/python-modules/flit-core/default.nix
+++ b/pkgs/development/python-modules/flit-core/default.nix
@@ -1,6 +1,5 @@
 { lib
 , buildPythonPackage
-, callPackage
 , flit
 }:
 
@@ -9,28 +8,15 @@ buildPythonPackage rec {
   inherit (flit) version;
   format = "pyproject";
 
-  outputs = [
-    "out"
-    "testsout"
-  ];
-
   inherit (flit) src patches;
 
-  preConfigure = ''
-    cd flit_core
-  '';
-
-  postInstall = ''
-    mkdir $testsout
-    cp -R ../tests $testsout/tests
-  '';
+  sourceRoot = "source/flit_core";
 
-  # check in passthru.tests.pytest to escape infinite recursion with setuptools-scm
+  # Tests are run in the "flit" package.
   doCheck = false;
 
   passthru.tests = {
     inherit flit;
-    pytest = callPackage ./tests.nix { };
   };
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/flit-core/tests.nix b/pkgs/development/python-modules/flit-core/tests.nix
deleted file mode 100644
index 49d6ac89fce6..000000000000
--- a/pkgs/development/python-modules/flit-core/tests.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{ buildPythonPackage
-, flit
-, flit-core
-, pytestCheckHook
-, testpath
-}:
-
-buildPythonPackage {
-  pname = "flit-core";
-  inherit (flit-core) version;
-
-  src = flit-core.testsout;
-
-  dontBuild = true;
-  dontInstall = true;
-
-  nativeCheckInputs = [
-    flit
-    pytestCheckHook
-    testpath
-  ];
-}
