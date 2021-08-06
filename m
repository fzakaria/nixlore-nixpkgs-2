From: "Alexander Kiselyov" <aleksandr.kiselyov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.torchvision: applied suggestions from code review
Date: Fri, 06 Aug 2021 17:13:51 +0000
Message-ID: <132917.patch.46676063acf3@nixpkgs.nixlore.dev>
In-Reply-To: <132917@nixpkgs.nixlore.dev>
References: <132917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132917/commits/46676063acf3994c27548f7e5b55a7c8aae25601
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Style and library use fixes.

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../python-modules/torchvision/default.nix      | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/torchvision/default.nix b/pkgs/development/python-modules/torchvision/default.nix
index 09e8c9c28ad5..fc9905881cb6 100644
--- a/pkgs/development/python-modules/torchvision/default.nix
+++ b/pkgs/development/python-modules/torchvision/default.nix
@@ -13,7 +13,7 @@
 , pytest
 , cudatoolkit
 , cudnn
-, cudaSupport ? null  # by default uses the value from pytorch
+, cudaSupport ? pytorch.cudaSupport or false # by default uses the value from pytorch
 }:
 
 let
@@ -21,8 +21,7 @@ let
     name = "${cudatoolkit.name}-unsplit";
     paths = [ cudatoolkit.out cudatoolkit.lib ];
   };
-  final_cudaSupport = if cudaSupport == null then pytorch.cudaSupport else cudaSupport;
-  cudaArchStr = if final_cudaSupport then lib.strings.concatStringsSep ";" pytorch.cudaArchList else "";
+  cudaArchStr = lib.optionalString cudaSupport lib.strings.concatStringsSep ";" pytorch.cudaArchList;
 in buildPythonPackage rec {
   pname = "torchvision";
   version = "0.10.0";
@@ -34,19 +33,21 @@ in buildPythonPackage rec {
     sha256 = "13j04ij0jmi58nhav1p69xrm8dg7jisg23268i3n6lnms37n02kc";
   };
 
-  nativeBuildInputs = [ libpng ninja which ] ++ lib.optional final_cudaSupport [ cudatoolkit_joined ];
+  nativeBuildInputs = [ libpng ninja which ]
+    ++ lib.optionals cudaSupport [ cudatoolkit_joined ];
 
   TORCHVISION_INCLUDE = "${libjpeg_turbo.dev}/include/";
   TORCHVISION_LIBRARY = "${libjpeg_turbo}/lib/";
 
-  buildInputs = [ libjpeg_turbo libpng ] ++ lib.optional final_cudaSupport [ cudnn ];
+  buildInputs = [ libjpeg_turbo libpng ]
+    ++ lib.optionals cudaSupport [ cudnn ];
 
   propagatedBuildInputs = [ numpy pillow pytorch scipy ];
 
-  preBuild = if final_cudaSupport then ''
+  preBuild = lib.optionalString cudaSupport ''
     export TORCH_CUDA_ARCH_LIST="${cudaArchStr}"
     export FORCE_CUDA=1
-  '' else "";
+  '';
 
   # tries to download many datasets for tests
   doCheck = false;
@@ -61,7 +62,7 @@ in buildPythonPackage rec {
     description = "PyTorch vision library";
     homepage = "https://pytorch.org/";
     license = licenses.bsd3;
-    platforms = with platforms; linux ++ lib.optionals (!final_cudaSupport) darwin;
+    platforms = with platforms; linux ++ lib.optionals (!cudaSupport) darwin;
     maintainers = with maintainers; [ ericsagnes ];
   };
 }
