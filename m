From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/37] pythonPackages.pyparted: fix buildInputs
Date: Tue, 03 Nov 2020 11:06:02 +0000
Message-ID: <102613.patch.90835a3658ff@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613/commits/90835a3658ffced304b61433f13bb7cfa9dbe873
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyparted/default.nix | 12 +++++++-----
 pkgs/top-level/python-packages.nix                   |  5 +++--
 2 files changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pyparted/default.nix b/pkgs/development/python-modules/pyparted/default.nix
index 5d3834966add..0752fdb8cdd9 100644
--- a/pkgs/development/python-modules/pyparted/default.nix
+++ b/pkgs/development/python-modules/pyparted/default.nix
@@ -2,9 +2,11 @@
 , fetchFromGitHub
 , buildPythonPackage
 , isPyPy
-, pkgs
+, parted
 , python
 , six
+, e2fsprogs
+, pkg-config
 }:
 
 buildPythonPackage rec {
@@ -20,7 +22,7 @@ buildPythonPackage rec {
   };
 
   postPatch = ''
-    sed -i -e 's|mke2fs|${pkgs.e2fsprogs}/bin/mke2fs|' tests/baseclass.py
+    sed -i -e 's|mke2fs|${e2fsprogs}/bin/mke2fs|' tests/baseclass.py
     sed -i -e '
       s|e\.path\.startswith("/tmp/temp-device-")|"temp-device-" in e.path|
     ' tests/test__ped_ped.py
@@ -35,12 +37,12 @@ buildPythonPackage rec {
   ];
 
   preConfigure = ''
-    PATH="${pkgs.parted}/sbin:$PATH"
+    PATH="${parted}/sbin:$PATH"
   '';
 
-  nativeBuildInputs = [ pkgs.pkgconfig ];
+  nativeBuildInputs = [ pkg-config ];
   checkInputs = [ six ];
-  requiredPythonModules = [ pkgs.parted ];
+  buildInputs = [ parted ];
 
   checkPhase = ''
     patchShebangs Makefile
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 55b286bb4bfd..697075060720 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17,7 +17,6 @@ with pkgs.lib;
 let
   python_ = python;
   packages = ( self:
-
 let
   python = toPythonModule python_;
 
@@ -5290,7 +5289,9 @@ in {
 
   pyparsing = callPackage ../development/python-modules/pyparsing { };
 
-  pyparted = callPackage ../development/python-modules/pyparted { };
+  pyparted = callPackage ../development/python-modules/pyparted {
+    inherit (pkgs) parted;
+  };
 
   pypblib = callPackage ../development/python-modules/pypblib { };
 
