From: "ran xiao" <ben.xiao@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] download additional models
Date: Wed, 19 Oct 2022 06:07:32 +0000
Message-ID: <196708.patch.990dc26ae164@nixpkgs.nixlore.dev>
In-Reply-To: <196708@nixpkgs.nixlore.dev>
References: <196708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196708/commits/990dc26ae164fb40cbfc25113973a7175e47eb06
X-GitHub-Login: benxiao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mediapipe/default.nix      | 23 +++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/mediapipe/default.nix b/pkgs/development/python-modules/mediapipe/default.nix
index a1ec3b6cb95f..ce486ab74f13 100644
--- a/pkgs/development/python-modules/mediapipe/default.nix
+++ b/pkgs/development/python-modules/mediapipe/default.nix
@@ -1,6 +1,8 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, fetchurl
+, curl
 , python3
 , pythonOlder
 , pythonAtLeast
@@ -27,13 +29,20 @@ let
 in
 
 buildPythonPackage rec {
-  
+
   inherit pname version;
   disabled = pythonOlder "3.8" || pythonAtLeast "3.11";
   format = "wheel";
   doCheck = false;
 
-  src = let
+
+  poseHeavy = fetchurl {
+    url="https://storage.googleapis.com/mediapipe-assets/pose_landmark_heavy.tflite";
+    sha256="sha256-WeQtcbzUTL26vEGfD/dmhllf0mVBlWa9QAnvcD6o4f4=";
+  }; 
+
+  src =
+    let
       pyShortVersion = "cp${builtins.replaceStrings ["."] [""] python.pythonVersion}";
       binary-hash = (import ./binary-hashes.nix)."${pyShortVersion}";
     in
@@ -48,8 +57,8 @@ buildPythonPackage rec {
   nativeBuildInputs = [ pythonRelaxDepsHook autoPatchelfHook ];
 
   pythonRemoveDeps = [ "opencv-contrib-python" ];
-    
-  pythonRelaxDeps = ["protobuf"];
+
+  pythonRelaxDeps = [ "protobuf" ];
 
   propagatedBuildInputs = with python.pkgs;[
     opencv4
@@ -60,6 +69,12 @@ buildPythonPackage rec {
     matplotlib
   ];
 
+
+  postInstall = ''
+  cp ${poseHeavy} $out/${python.sitePackages}/mediapipe/modules/pose_landmark/pose_landmark_heavy.tflite
+  '';
+
+
   pythonImportsCheck = [ "mediapipe" ];
 
   meta = with lib; {
