From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/20] python3Packages.tensorflow: put custom patchelf into nativeBuildInputs
Date: Wed, 08 Sep 2021 05:35:20 +0000
Message-ID: <137069.patch.fefedd02e645@nixpkgs.nixlore.dev>
In-Reply-To: <137069@nixpkgs.nixlore.dev>
References: <137069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137069/commits/fefedd02e6458ded537cfafa53f1fcdd5e5be076
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tensorflow/default.nix         | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
index d7333156c51c..60cdc0b9830e 100644
--- a/pkgs/development/python-modules/tensorflow/default.nix
+++ b/pkgs/development/python-modules/tensorflow/default.nix
@@ -399,14 +399,17 @@ in buildPythonPackage {
     tensorflow-tensorboard_2
   ];
 
+  # NOTE: Switch back to `addOpenGLRunpath "$lib"` and the built-in `patchelf`
+  # once https://github.com/NixOS/patchelf/pull/256 is merged and released as
+  # the default version in nixpkgs. By adding our own patchelf to
+  # nativeBuildInputs, we can use the fixed version.
+  nativeBuildInputs = [ patchelf ];
+
   postFixup = lib.optionalString cudaSupport ''
-    # NOTE: Switch back to `addOpenGLRunpath "$lib"` and the built-in `patchelf`
-    # once https://github.com/NixOS/patchelf/pull/256 is merged and released as
-    # the default version in nixpkgs.
-    patchelf=${patchelf}/bin/patchelf
+    patchelf --version
     find $out -type f \( -name '*.so' -or -name '*.so.*' \) | while read lib; do
-      $patchelf --set-rpath "/run/opengl-driver:$($patchelf --print-rpath "$lib")" "$lib"
-      $patchelf --set-rpath "${cudatoolkit}/lib:${cudatoolkit.lib}/lib:${cudnn}/lib:${nccl}/lib:$($patchelf --print-rpath "$lib")" "$lib"
+      patchelf --set-rpath "/run/opengl-driver:$(patchelf --print-rpath "$lib")" "$lib"
+      patchelf --set-rpath "${cudatoolkit}/lib:${cudatoolkit.lib}/lib:${cudnn}/lib:${nccl}/lib:$(patchelf --print-rpath "$lib")" "$lib"
     done
   '';
 
