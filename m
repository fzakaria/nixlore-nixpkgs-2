From: "Guanpeng Xu" <herberteuler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] mathematica: use `cudaPackages` instead of `cudatoolkit`
Date: Mon, 09 May 2022 06:41:54 +0000
Message-ID: <172136.patch.a438d7f7ea0f@nixpkgs.nixlore.dev>
In-Reply-To: <172136@nixpkgs.nixlore.dev>
References: <172136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172136/commits/a438d7f7ea0fa917e027cc0b609914b20f0599f3
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/mathematica/default.nix         |  4 ++--
 .../science/math/mathematica/generic.nix         | 16 +++++++++-------
 pkgs/top-level/all-packages.nix                  |  2 +-
 3 files changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
index d27ba74fded9..c5eb6b06a514 100644
--- a/pkgs/applications/science/math/mathematica/default.nix
+++ b/pkgs/applications/science/math/mathematica/default.nix
@@ -44,7 +44,7 @@
 , zlib
 # settings and optional packages
 , cudaSupport ? false
-, cudatoolkit ? null
+, cudaPackages ? null
 , lang ? "en"
 , version ? null
 }:
@@ -129,7 +129,7 @@ import real-drv {
     xorg
     zlib;
 
-  inherit cudaSupport cudatoolkit;
+  inherit cudaSupport cudaPackages;
 
   inherit (found-version) version lang src;
 
diff --git a/pkgs/applications/science/math/mathematica/generic.nix b/pkgs/applications/science/math/mathematica/generic.nix
index 86b766c4bb9d..510cbb9d31e2 100644
--- a/pkgs/applications/science/math/mathematica/generic.nix
+++ b/pkgs/applications/science/math/mathematica/generic.nix
@@ -42,16 +42,18 @@
 , zlib
 , lang ? "en"
 , cudaSupport ? false
-, cudatoolkit ? null
+, cudaPackages ? null
 , ...
 }:
 
-let cudaEnv = runCommand "mathematica-cuda" {} ''
-  mkdir -p $out
-  ${lndir}/bin/lndir ${cudatoolkit} $out
-  ${lndir}/bin/lndir ${cudatoolkit.lib} $out
-  ln -s ${addOpenGLRunpath.driverLink}/lib/libcuda.so $out/lib64
-'';
+let cudatoolkit = cudaPackages.cudatoolkit;
+
+    cudaEnv = runCommand "mathematica-cuda" {} ''
+      mkdir -p $out
+      ${lndir}/bin/lndir ${cudatoolkit} $out
+      ${lndir}/bin/lndir ${cudatoolkit.lib} $out
+      ln -s ${addOpenGLRunpath.driverLink}/lib/libcuda.so $out/lib64
+    '';
 
 in stdenv.mkDerivation {
   inherit meta name src version;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 080a651370f9..96ac776b17d8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32930,7 +32930,7 @@ with pkgs;
 
   mathematica-cuda = callPackage ../applications/science/math/mathematica {
     cudaSupport = true;
-    cudatoolkit = cudatoolkit;
+    cudaPackages = cudaPackages;
   };
 
   mathematica9 = callPackage ../applications/science/math/mathematica {
