From: "Matt Wittmann" <mcwitt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] Clean unnecessary string interpolation
Date: Wed, 05 Jan 2022 03:23:38 +0000
Message-ID: <153542.patch.cbc2d739d091@nixpkgs.nixlore.dev>
In-Reply-To: <153542@nixpkgs.nixlore.dev>
References: <153542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153542/commits/cbc2d739d0917791927218c64ae12119d6b57454
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/cudatoolkit/common.nix          | 20 +++++++++----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/compilers/cudatoolkit/common.nix b/pkgs/development/compilers/cudatoolkit/common.nix
index 6fc1c6dbcb96..ae394891b162 100644
--- a/pkgs/development/compilers/cudatoolkit/common.nix
+++ b/pkgs/development/compilers/cudatoolkit/common.nix
@@ -205,12 +205,11 @@ stdenv.mkDerivation rec {
         patchelf --set-rpath "$rpath2" --force-rpath $i
       fi
     done < <(find $out $lib $doc -type f -print0)
-    ${lib.optionalString (lib.versionAtLeast version "11") ''
-      while IFS= read -r -d $'\0' i; do
-        echo "patching $i..."
-        patchelf --set-rpath "$rpath:\$ORIGIN" $i
-      done < <(find $out/target-linux-x64 -type f -name '*.so' -print0)
-    ''}
+  '' + lib.optionalString (lib.versionAtLeast version "11") ''
+    while IFS= read -r -d $'\0' i; do
+      echo "patching $i..."
+      patchelf --set-rpath "$rpath:\$ORIGIN" $i
+    done < <(find $out/target-linux-x64 -type f -name '*.so' -print0)
   '';
 
   # Set RPATH so that libcuda and other libraries in
@@ -220,11 +219,10 @@ stdenv.mkDerivation rec {
   # --force-rpath prevents changing RPATH (set above) to RUNPATH.
   postFixup = ''
     addOpenGLRunpath --force-rpath {$out,$lib}/lib/lib*.so
-    ${lib.optionalString (lib.versionAtLeast version "11") ''
-      addOpenGLRunpath $out/cuda_sanitizer_api/compute-sanitizer/*
-      addOpenGLRunpath $out/cuda_sanitizer_api/compute-sanitizer/x86/*
-      addOpenGLRunpath $out/target-linux-x64/*
-    ''}
+  '' + lib.optionalString (lib.versionAtLeast version "11") ''
+    addOpenGLRunpath $out/cuda_sanitizer_api/compute-sanitizer/*
+    addOpenGLRunpath $out/cuda_sanitizer_api/compute-sanitizer/x86/*
+    addOpenGLRunpath $out/target-linux-x64/*
   '';
 
   # cuda-gdb doesn't run correctly when not using sandboxing, so
