From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] move toPythonModule back to python-packages.nix
Date: Sat, 26 Dec 2020 10:38:08 +0000
Message-ID: <107617.patch.10553fc2c99d@nixpkgs.nixlore.dev>
In-Reply-To: <107617@nixpkgs.nixlore.dev>
References: <107617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107617/commits/10553fc2c99da80c16a6e0e1384e05b6fdf34016
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/vtk/generic.nix |  6 ++----
 pkgs/top-level/python-packages.nix         | 12 ++++++------
 2 files changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
index 17954573e150..56b8cbc8fb15 100644
--- a/pkgs/development/libraries/vtk/generic.nix
+++ b/pkgs/development/libraries/vtk/generic.nix
@@ -13,9 +13,7 @@ let
 
   pythonMajor = if pythonInterpreter.isPy3 then "3" else if pythonInterpreter.isPy2 then "2" else throw "vtk: vtk only supports python 2.x and 3.x";
 
-  maybeToPythonModule = if enablePython then pythonInterpreter.pkgs.toPythonModule else lib.id;
-
-in maybeToPythonModule (stdenv.mkDerivation rec {
+in stdenv.mkDerivation rec {
   pname = "vtk${optionalString enableQt "-qvtk"}";
   version = "${majorVersion}.${minorVersion}";
 
@@ -95,4 +93,4 @@ in maybeToPythonModule (stdenv.mkDerivation rec {
     maintainers = with maintainers; [ knedlsepp tfmoraes lheckemann ];
     platforms = with platforms; unix;
   };
-})
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 59f76e4dd67e..70e9aad6cbb0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7747,18 +7747,18 @@ in {
   vsts-cd-manager = callPackage ../development/python-modules/vsts-cd-manager { };
 
   vtk = vtk_7;
-  vtk_7 = pkgs.vtk_7.override {
+  vtk_7 = toPythonModule (pkgs.vtk_7.override {
     pythonInterpreter = python;
     enablePython = true;
-  };
-  vtk_8 = pkgs.vtk_8.override {
+  });
+  vtk_8 = toPythonModule (pkgs.vtk_8.override {
     pythonInterpreter = python;
     enablePython = true;
-  };
-  vtk_9 = pkgs.vtk_9.override {
+  });
+  vtk_9 = toPythonModule (pkgs.vtk_9.override {
     pythonInterpreter = python;
     enablePython = true;
-  };
+  });
 
   vultr = callPackage ../development/python-modules/vultr { };
 
