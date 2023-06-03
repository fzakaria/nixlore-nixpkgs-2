From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xdg: remove
Date: Sat, 03 Jun 2023 22:33:05 +0000
Message-ID: <235851.patch.c6ecfda4e2df@nixpkgs.nixlore.dev>
In-Reply-To: <235851@nixpkgs.nixlore.dev>
References: <235851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235851/commits/c6ecfda4e2df37a2f1480e50c2140299f5363a1f
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/bitwarden-menu/default.nix | 11 +++++++++--
 pkgs/development/python-modules/rmcl/default.nix  |  9 ++++++---
 pkgs/development/python-modules/rmrl/default.nix  | 11 +++++++++--
 pkgs/tools/filesystems/rmfuse/default.nix         |  7 +++++--
 pkgs/tools/text/frogmouth/default.nix             | 14 ++++++++------
 pkgs/top-level/python-aliases.nix                 |  1 +
 pkgs/top-level/python-packages.nix                |  2 --
 7 files changed, 38 insertions(+), 17 deletions(-)

diff --git a/pkgs/applications/misc/bitwarden-menu/default.nix b/pkgs/applications/misc/bitwarden-menu/default.nix
index 95ec2826a52a..b0f55dea0e3e 100644
--- a/pkgs/applications/misc/bitwarden-menu/default.nix
+++ b/pkgs/applications/misc/bitwarden-menu/default.nix
@@ -2,7 +2,7 @@
 , buildPythonApplication
 , fetchPypi
 , pynput
-, xdg
+, xdg-base-dirs
 }:
 
 buildPythonApplication rec {
@@ -15,9 +15,16 @@ buildPythonApplication rec {
     hash = "sha256-OC+MHEiUU6bDT2wSSDtu0KnwDwBpbLTBta0xjfuzlOI=";
   };
 
+  postPatch = ''
+    substituteInPlace bwm/__init__.py \
+      --replace 'from xdg import' 'from xdg_base_dirs import'
+    substituteInPlace setup.py \
+      --replace '"xdg"' '"xdg-base-dirs"'
+  '';
+
   propagatedBuildInputs = [
     pynput
-    xdg
+    xdg-base-dirs
   ];
 
   doCheck = false;
diff --git a/pkgs/development/python-modules/rmcl/default.nix b/pkgs/development/python-modules/rmcl/default.nix
index 001992f539eb..35738dd1a9e4 100644
--- a/pkgs/development/python-modules/rmcl/default.nix
+++ b/pkgs/development/python-modules/rmcl/default.nix
@@ -5,7 +5,7 @@
 , poetry-core
 , asks
 , trio
-, xdg
+, xdg-base-dirs
 }:
 
 buildPythonPackage rec {
@@ -23,7 +23,10 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace '= "^' '= ">='
+      --replace '= "^' '= ">=' \
+      --replace 'xdg = ' 'xdg-base-dirs = '
+    substituteInPlace rmcl/{config,datacache}.py \
+      --replace 'from xdg import' 'from xdg_base_dirs import'
   '';
 
   nativeBuildInputs = [
@@ -33,7 +36,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     asks
     trio
-    xdg
+    xdg-base-dirs
   ];
 
   # upstream has no tests
diff --git a/pkgs/development/python-modules/rmrl/default.nix b/pkgs/development/python-modules/rmrl/default.nix
index 48a33ca47cde..4c020281b635 100644
--- a/pkgs/development/python-modules/rmrl/default.nix
+++ b/pkgs/development/python-modules/rmrl/default.nix
@@ -7,7 +7,7 @@
 , reportlab
 , setuptools
 , svglib
-, xdg
+, xdg-base-dirs
 }:
 
 buildPythonPackage rec {
@@ -25,6 +25,13 @@ buildPythonPackage rec {
     hash = "sha256-13pMfRe2McWDpBTlJy/TBT0W5wyd0EXDoocxeIzmqCo=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace 'xdg = "^5.0.1"' 'xdg-base-dirs = "^6.0.0"'
+    substituteInPlace rmrl/constants.py \
+      --replace 'from xdg import' 'from xdg_base_dirs import'
+  '';
+
   nativeBuildInputs = [
     poetry-core
   ];
@@ -34,7 +41,7 @@ buildPythonPackage rec {
     reportlab
     setuptools
     svglib
-    xdg
+    xdg-base-dirs
   ];
 
   # upstream has no tests
diff --git a/pkgs/tools/filesystems/rmfuse/default.nix b/pkgs/tools/filesystems/rmfuse/default.nix
index ace05d061665..802c82f13da4 100644
--- a/pkgs/tools/filesystems/rmfuse/default.nix
+++ b/pkgs/tools/filesystems/rmfuse/default.nix
@@ -18,7 +18,10 @@ python3.pkgs.buildPythonApplication rec {
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace 'bidict = "^' 'bidict = ">='
+      --replace 'bidict = "^' 'bidict = ">=' \
+      --replace 'xdg = "^5.0.1"' 'xdg-base-dirs = "^6.0.0"'
+    substituteInPlace rmfuse/config.py \
+      --replace 'from xdg import' 'from xdg_base_dirs import'
   '';
 
   nativeBuildInputs = with python3.pkgs; [
@@ -30,7 +33,7 @@ python3.pkgs.buildPythonApplication rec {
     rmrl
     rmcl
     pyfuse3
-    xdg
+    xdg-base-dirs
   ];
 
   meta = {
diff --git a/pkgs/tools/text/frogmouth/default.nix b/pkgs/tools/text/frogmouth/default.nix
index 658d06564966..9bb4e7263d12 100644
--- a/pkgs/tools/text/frogmouth/default.nix
+++ b/pkgs/tools/text/frogmouth/default.nix
@@ -15,20 +15,22 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-BgJdcdIgYNZUJLWDgUWIDyiSSAkLdePYus3IYQo/QpY=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace 'xdg = "' 'xdg-base-dirs = "'
+    substituteInPlace frogmouth/data/{config,data_directory}.py \
+      --replace 'from xdg import' 'from xdg_base_dirs import'
+  '';
+
   nativeBuildInputs = [
     python3.pkgs.poetry-core
-    python3.pkgs.pythonRelaxDepsHook
   ];
 
   propagatedBuildInputs = with python3.pkgs; [
     httpx
     textual
     typing-extensions
-    xdg
-  ];
-
-  pythonRelaxDeps = [
-    "xdg"
+    xdg-base-dirs
   ];
 
   pythonImportsCheck = [ "frogmouth" ];
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 3fb7e5a82bf7..b99b3c14028e 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -323,6 +323,7 @@ mapAliases ({
   wxPython_4_0 = throw "wxPython_4_0 has been removed, use wxPython_4_2 instead"; # added 2023-03-19
   wxPython_4_1 = throw "wxPython_4_1 has been removed, use wxPython_4_2 instead"; # added 2023-03-19
   WSME = wsme; # added 2023-02-19
+  xdg = throw "xdg was deprecated upstream due to a name collision; development continues as xdg-base-dirs"; # added 2023-06-03
   xenomapper = throw "xenomapper was moved to pkgs.xenomapper"; # added 2021-12-31
   XlsxWriter = xlsxwriter; # added 2023-02-19
   Yapsy = yapsy; # added 2023-02-19
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 77cc4ad2c095..a677c512a26d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13108,8 +13108,6 @@ self: super: with self; {
 
   xcffib = callPackage ../development/python-modules/xcffib { };
 
-  xdg = callPackage ../development/python-modules/xdg { };
-
   xdg-base-dirs = callPackage ../development/python-modules/xdg-base-dirs { };
 
   xdis = callPackage ../development/python-modules/xdis { };
