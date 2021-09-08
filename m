From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/20] python3Packages.tensorflowWithCuda: fix patchelf failures
Date: Wed, 08 Sep 2021 05:35:17 +0000
Message-ID: <137069.patch.d4d40f67d504@nixpkgs.nixlore.dev>
In-Reply-To: <137069@nixpkgs.nixlore.dev>
References: <137069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137069/commits/d4d40f67d504c752006cbd061a336d772e7a80c7
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tensorflow/default.nix           | 13 +++++++------
 pkgs/top-level/python-packages.nix                  | 10 ++++++++++
 2 files changed, 17 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
index 594b4f9c632f..65737b052b32 100644
--- a/pkgs/development/python-modules/tensorflow/default.nix
+++ b/pkgs/development/python-modules/tensorflow/default.nix
@@ -1,5 +1,5 @@
 { stdenv, bazel_3, buildBazelPackage, isPy3k, lib, fetchFromGitHub, symlinkJoin
-, addOpenGLRunpath, fetchpatch
+, addOpenGLRunpath, fetchpatch, patchelf
 # Python deps
 , buildPythonPackage, pythonOlder, pythonAtLeast, python
 # Python libraries
@@ -400,13 +400,14 @@ in buildPythonPackage {
     tensorflow-tensorboard_2
   ];
 
-  nativeBuildInputs = lib.optional cudaSupport addOpenGLRunpath;
-
   postFixup = lib.optionalString cudaSupport ''
+    # NOTE: Switch back to `addOpenGLRunpath "$lib"` and the built-in `patchelf`
+    # once https://github.com/NixOS/patchelf/pull/256 is merged and released as
+    # the default version in nixpkgs.
+    patchelf=${patchelf}/bin/patchelf
     find $out -type f \( -name '*.so' -or -name '*.so.*' \) | while read lib; do
-      addOpenGLRunpath "$lib"
-
-      patchelf --set-rpath "${cudatoolkit}/lib:${cudatoolkit.lib}/lib:${cudnn}/lib:${nccl}/lib:$(patchelf --print-rpath "$lib")" "$lib"
+      $patchelf --set-rpath "/run/opengl-driver:$($patchelf --print-rpath "$lib")" "$lib"
+      $patchelf --set-rpath "${cudatoolkit}/lib:${cudatoolkit.lib}/lib:${cudnn}/lib:${nccl}/lib:$($patchelf --print-rpath "$lib")" "$lib"
     done
   '';
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9f1d53b6a440..547e93403f96 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8722,6 +8722,16 @@ in {
 
   tensorflowWithCuda = self.tensorflow.override {
     cudaSupport = true;
+    # See https://github.com/NixOS/patchelf/pull/256#issuecomment-915617721.
+    # This can be removed once that PR is merged and released.
+    patchelf = pkgs.patchelfUnstable.overrideAttrs(old: {
+      src = pkgs.fetchFromGitHub {
+        owner = "andrewla";
+        repo = "patchelf";
+        rev = "c99745d4040e0b0a9596828e791dbdf1058cd07a";
+        sha256 = "sha256:0b7m7v89c570901pcgv8pdpy42320jndb7gdxsr0ghq810j2ykjn";
+      };
+    });
   };
 
   tensorflowWithoutCuda = self.tensorflow.override {
