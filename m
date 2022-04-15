From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] cudaPackages.cudnn: use automatic hooks for rpath
Date: Fri, 15 Apr 2022 03:42:05 +0000
Message-ID: <168748.patch.98121e6dd2aa@nixpkgs.nixlore.dev>
In-Reply-To: <168748@nixpkgs.nixlore.dev>
References: <168748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168748/commits/98121e6dd2aa11d29b62869e4ba7b1b0581be9cd
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as a more common way to use addOpenGLRunpath and autoPatchelf with cudaPackages
---
 .../libraries/science/math/cudnn/generic.nix  | 21 +++++++++----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
index 69f4d27eef9c..e2bea8e4eede 100644
--- a/pkgs/development/libraries/science/math/cudnn/generic.nix
+++ b/pkgs/development/libraries/science/math/cudnn/generic.nix
@@ -1,10 +1,10 @@
 { stdenv
 , lib
 , zlib
-, autoPatchelfHook
 , cudaPackages
+, autoPatchelfHook
+, autoAddOpenGLRunpathHook
 , fetchurl
-, addOpenGLRunpath
 , # The distributed version of CUDNN includes both dynamically liked .so files,
   # as well as statically linked .a files.  However, CUDNN is quite large
   # (multiple gigabytes), so you can save some space in your nix store by
@@ -39,7 +39,14 @@ stdenv.mkDerivation {
     inherit url hash sha256;
   };
 
-  nativeBuildInputs = [ autoPatchelfHook addOpenGLRunpath ];
+  # Check and normalize Runpath against DT_NEEDED using autoPatchelf.
+  # Prepend /run/opengl-driver/lib using addOpenGLRunpath
+  # so that libcuda (which is not part of DT_NEEDED)
+  # can be found at runtime with dlopen().
+  nativeBuildInputs = [
+    autoPatchelfHook
+    autoAddOpenGLRunpathHook
+  ];
 
   # Used by autoPatchelfHook
   buildInputs = builtins.map lib.getLib [
@@ -66,17 +73,9 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
-  # Check and normalize Runpath against DT_NEEDED using autoPatchelf.
-  # Prepend /run/opengl-driver/lib using addOpenGLRunpath
-  # so that libcuda (which is not part of DT_NEEDED)
-  # can be found at runtime with dlopen().
   # Without --add-needed autoPatchelf forgets $ORIGIN on cuda>=8.0.5.
-  dontAutoPatchelf = true;
   postFixup = lib.optionalString (lib.versionAtLeast fullVersion "8.0.5") ''
     patchelf $out/lib/libcudnn.so --add-needed libcudnn_cnn_infer.so
-  '' ++ ''
-    autoPatchelf $out
-    addOpenGLRunpath $out/lib/lib*.so
   '';
 
   passthru = {
