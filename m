From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mayavi: 4.7.1 -> 4.7.2; vtk -> vtk_9
Date: Wed, 09 Sep 2020 21:29:45 +0000
Message-ID: <97602.patch.44ab31223c8f@nixpkgs.nixlore.dev>
In-Reply-To: <97602@nixpkgs.nixlore.dev>
References: <97602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97602/commits/44ab31223c8fa8bc05bbf62b5349c6f115471cf4
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - also removed python3Packages.vtk_{7,8} since nothing uses these and they're expensive to build
---
 .../python-modules/mayavi/default.nix           | 10 +++++-----
 pkgs/top-level/python-packages.nix              | 17 +++++------------
 2 files changed, 10 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/mayavi/default.nix b/pkgs/development/python-modules/mayavi/default.nix
index 2fd536609076..01d7b8a646a5 100644
--- a/pkgs/development/python-modules/mayavi/default.nix
+++ b/pkgs/development/python-modules/mayavi/default.nix
@@ -1,17 +1,17 @@
 { lib, buildPythonPackage, isPy27, fetchPypi, wrapQtAppsHook
-, pyface, pygments, numpy, vtk, traitsui, envisage, apptools, pyqt5
+, pyface, pygments, numpy, vtk_9, traitsui, envisage, apptools, pyqt5
 }:
 
 buildPythonPackage rec {
   pname = "mayavi";
-  version = "4.7.1";
+  version = "4.7.2";
 
   disabled = isPy27;
 
   src = fetchPypi {
     inherit pname version;
-    extension = "tar.bz2";
-    sha256 = "095p7mds6kqqrp7xqv24iygr3mw85rm7x41wb5y4yc3gi1pznldy";
+    extension = "tar.gz";
+    sha256 = "0wxk7icv37n4sb28wj8pshf4i4kpp1sisibzmg60wp29aw3jj1x2";
   };
 
   postPatch = ''
@@ -27,7 +27,7 @@ buildPythonPackage rec {
   nativeBuildInputs = [ wrapQtAppsHook ];
 
   propagatedBuildInputs = [
-    pyface pygments numpy vtk traitsui envisage apptools pyqt5
+    pyface pygments numpy vtk_9 traitsui envisage apptools pyqt5
   ];
 
   doCheck = false; # Needs X server
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2076ae2ec54a..cdccceabbbce 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3916,7 +3916,7 @@ in {
 
   mayavi = pkgs.libsForQt5.callPackage ../development/python-modules/mayavi {
     inherit buildPythonPackage isPy27 fetchPypi;
-    inherit (self) pyface pygments numpy vtk traitsui envisage apptools pyqt5;
+    inherit (self) pyface pygments numpy vtk_9 traitsui envisage apptools pyqt5;
   };
 
   mccabe = callPackage ../development/python-modules/mccabe { };
@@ -8030,19 +8030,12 @@ in {
 
   vsts-cd-manager = callPackage ../development/python-modules/vsts-cd-manager { };
 
-  vtk = self.vtk_7;
-  vtk_7 = toPythonModule (pkgs.vtk_7.override {
-    pythonInterpreter = python;
-    enablePython = true;
-  });
-  vtk_8 = toPythonModule (pkgs.vtk_8.override {
-    pythonInterpreter = python;
-    enablePython = true;
-  });
-  vtk_9 = toPythonModule (pkgs.vtk_9.override {
+  vtk = self.vtk_9;
+
+  vtk_9 = disabledIf isPy27 (toPythonModule (pkgs.vtk_9.override {
     pythonInterpreter = python;
     enablePython = true;
-  });
+  }));
 
   vultr = callPackage ../development/python-modules/vultr { };
 
