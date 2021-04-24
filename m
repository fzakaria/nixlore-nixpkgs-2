From: "piegames" <git@piegames.de>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_05/11]_python3Packages.detectron2:_0.2.1_=E2=86=92_0.5?=
Date: Sat, 24 Apr 2021 11:30:47 +0000
Message-ID: <120517.patch.0543a857b589@nixpkgs.nixlore.dev>
In-Reply-To: <120517@nixpkgs.nixlore.dev>
References: <120517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120517/commits/0543a857b589e9c906762de630555a2c6e8e1feb
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/detectron2/default.nix     | 21 ++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/detectron2/default.nix b/pkgs/development/python-modules/detectron2/default.nix
index 33a45b8c6992..570e9176f878 100644
--- a/pkgs/development/python-modules/detectron2/default.nix
+++ b/pkgs/development/python-modules/detectron2/default.nix
@@ -1,14 +1,18 @@
 { lib
 , buildPythonPackage
+, black
 , cloudpickle
 , cython
 , fetchFromGitHub
+, fetchPypi
 , fvcore
+, hydra-core
 , matplotlib
+, omegaconf
+, pybind11
 , pycocotools
 , pydot
 , pytest
-, pytestrunner
 , pytorch
 , pyyaml
 , tensorflow-tensorboard
@@ -18,21 +22,28 @@
 
 buildPythonPackage rec {
   name = "detectron2";
-  version = "0.2.1";
+  version = "0.5";
 
   src = fetchFromGitHub {
     owner = "facebookresearch";
-    repo = "detectron2";
+    repo = name;
     rev = "v${version}";
-    sha256 = "0icy7pxgj83bir26z6qfb3wxas45jii4agldwf70my2fngp23qpj";
+    sha256 = "15fvf38vaxmnf5yhnn0dk9smf9gmkbs3mp1jfpxzxh4s3r05fvgd";
   };
 
+  patchPhase = ''
+    substituteInPlace setup.py --replace "black==21.4b2" "black>=21.4b2"
+  '';
+
   nativeBuildInputs = [
     which
   ];
 
   propagatedBuildInputs = [
+    black
     cython
+    omegaconf
+    pybind11
     pyyaml
     pytorch
     pydot
@@ -42,13 +53,13 @@ buildPythonPackage rec {
     matplotlib
     pycocotools
     tensorflow-tensorboard
+    hydra-core
   ];
 
   doCheck = false;
 
   checkInputs = [
     pytest
-    pytestrunner
   ];
 
   meta = with lib; {
