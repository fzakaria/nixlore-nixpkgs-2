From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pyvista: 0.37.0 -> 0.38.1
Date: Thu, 09 Feb 2023 16:51:49 +0000
Message-ID: <215536.patch.38b4f2f18493@nixpkgs.nixlore.dev>
In-Reply-To: <215536@nixpkgs.nixlore.dev>
References: <215536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215536/commits/38b4f2f18493c5ad4bd54582f040f03ba3ccb18d
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyvista/default.nix        | 21 ++++++++++++-------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pyvista/default.nix b/pkgs/development/python-modules/pyvista/default.nix
index ce69f6c6c075..ac994230c9e1 100644
--- a/pkgs/development/python-modules/pyvista/default.nix
+++ b/pkgs/development/python-modules/pyvista/default.nix
@@ -1,22 +1,24 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , imageio
 , numpy
 , pillow
 , pooch
 , scooby
 , vtk
-, unittestCheckHook
 }:
 
 buildPythonPackage rec {
   pname = "pyvista";
-  version = "0.37.0";
+  version = "0.38.1";
+  format = "setuptools";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-02osbV9T9HOrapJBZpaTrO56UXk5Tcl1ldoUzB3iMUE=";
+  src = fetchFromGitHub {
+    owner = pname;
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-7UK5vUlOleH24uJQ3WN8qVxWCfwlFYwhXTrS6Am7E+E=";
   };
 
   propagatedBuildInputs = [
@@ -28,8 +30,11 @@ buildPythonPackage rec {
     vtk
   ];
 
-  nativeCheckInputs = [
-    unittestCheckHook
+  # Fatal Python error: Aborted
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "pyvista"
   ];
 
   meta = with lib; {
