From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.cudnn: use libcublas if available
Date: Fri, 15 Apr 2022 06:55:23 +0000
Message-ID: <168755.patch.163a1ddcd21d@nixpkgs.nixlore.dev>
In-Reply-To: <168755@nixpkgs.nixlore.dev>
References: <168755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168755/commits/163a1ddcd21d5d6839bb42f0ee81abb8affe7096
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally, perform the patching using hooks.

Note that cudatoolkit is no longer propagated. This may cause some
breakage.
---
 .../libraries/science/math/cudnn/generic.nix  | 44 +++++++++----------
 1 file changed, 20 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
index 2e53bdcdfc4e..996025eee937 100644
--- a/pkgs/development/libraries/science/math/cudnn/generic.nix
+++ b/pkgs/development/libraries/science/math/cudnn/generic.nix
@@ -1,8 +1,11 @@
 { stdenv
 , lib
-, cudatoolkit
+, cudatoolkit ? null
+, libcublas ? null
+, zlib ? null
 , fetchurl
-, addOpenGLRunpath
+, autoPatchelfHook
+, autoAddOpenGLRunpathHook
 , # The distributed version of CUDNN includes both dynamically liked .so files,
   # as well as statically linked .a files.  However, CUDNN is quite large
   # (multiple gigabytes), so you can save some space in your nix store by
@@ -25,6 +28,8 @@ assert (hash != null) || (sha256 != null);
 let
   majorMinorPatch = version: lib.concatStringsSep "." (lib.take 3 (lib.splitVersion version));
   version = majorMinorPatch fullVersion;
+  # Use libcublas if available
+  withoutCudaToolkit = libcublas != null;
 in stdenv.mkDerivation {
   name = "cudatoolkit-${cudatoolkit.majorVersion}-cudnn-${version}";
 
@@ -35,7 +40,19 @@ in stdenv.mkDerivation {
     inherit url hash sha256;
   };
 
-  nativeBuildInputs = [ addOpenGLRunpath ];
+  nativeBuildInputs = [
+    autoAddOpenGLRunpathHook
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    stdenv.cc.cc.lib
+  ] ++ lib.optionals withoutCudaToolkit [
+    libcublas
+    zlib
+  ] ++ lib.optionals (!withoutCudaToolkit) [
+    cudatoolkit
+  ];
 
   # Some cuDNN libraries depend on things in cudatoolkit, eg.
   # libcudnn_ops_infer.so.8 tries to load libcublas.so.11. So we need to patch
@@ -46,15 +63,6 @@ in stdenv.mkDerivation {
   installPhase = ''
     runHook preInstall
 
-    function fixRunPath {
-      p=$(patchelf --print-rpath $1)
-      patchelf --set-rpath "''${p:+$p:}${lib.makeLibraryPath [ stdenv.cc.cc cudatoolkit.lib ]}:${cudatoolkit}/lib:\$ORIGIN/" $1
-    }
-
-    for sofile in {lib,lib64}/lib*.so; do
-      fixRunPath $sofile
-    done
-
     mkdir -p $out
     cp -a include $out/include
     [ -d "lib/" ] && cp -a lib $out/lib
@@ -66,18 +74,6 @@ in stdenv.mkDerivation {
     runHook postInstall
   '';
 
-  # Set RUNPATH so that libcuda in /run/opengl-driver(-32)/lib can be found.
-  # See the explanation in addOpenGLRunpath.
-  postFixup = ''
-    for lib in $out/lib/lib*.so; do
-      addOpenGLRunpath $lib
-    done
-  '';
-
-  propagatedBuildInputs = [
-    cudatoolkit
-  ];
-
   passthru = {
     inherit cudatoolkit;
     majorVersion = lib.versions.major version;
