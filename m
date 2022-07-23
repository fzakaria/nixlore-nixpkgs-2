From: "Chuang Zhu" <git@chuang.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] {realcugan,realesrgan,waifu2x}-ncnn-vulkan: fix installPhase
Date: Sat, 23 Jul 2022 08:01:18 +0000
Message-ID: <182551.patch.7ada706f57d4@nixpkgs.nixlore.dev>
In-Reply-To: <182551@nixpkgs.nixlore.dev>
References: <182551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182551/commits/7ada706f57d4151160acb62d3bb72015afe6a96b
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/realcugan-ncnn-vulkan/default.nix  | 5 +++++
 pkgs/tools/graphics/realesrgan-ncnn-vulkan/default.nix | 3 +++
 pkgs/tools/graphics/waifu2x-ncnn-vulkan/default.nix    | 5 +++++
 3 files changed, 13 insertions(+)

diff --git a/pkgs/tools/graphics/realcugan-ncnn-vulkan/default.nix b/pkgs/tools/graphics/realcugan-ncnn-vulkan/default.nix
index a0ad1a946121..2cd33ef90aa4 100644
--- a/pkgs/tools/graphics/realcugan-ncnn-vulkan/default.nix
+++ b/pkgs/tools/graphics/realcugan-ncnn-vulkan/default.nix
@@ -23,7 +23,9 @@ stdenv.mkDerivation rec {
   sourceRoot = "source/src";
 
   patches = [
+    # Fixes missing target SPIRV-Tools-opt
     ./cmakelists.patch
+    # Load models from $out/share/models instead of $out/bin
     ./models_path.patch
   ];
 
@@ -38,15 +40,18 @@ stdenv.mkDerivation rec {
     ++ lib.optional (!stdenv.isDarwin) libgcc;
 
   installPhase = ''
+    runHook preInstall
     mkdir -p $out/bin $out/share
     install -Dm555 realcugan-ncnn-vulkan $out/bin/
     cp -r ${src}/models $out/share
+    runHook postInstall
   '';
 
   meta = with lib; {
     description = "NCNN implementation of Real-CUGAN converter";
     homepage = "https://github.com/nihui/realcugan-ncnn-vulkan";
     license = licenses.mit;
+    platforms = platforms.unix;
     maintainers = with maintainers; [ chuangzhu ];
   };
 }
diff --git a/pkgs/tools/graphics/realesrgan-ncnn-vulkan/default.nix b/pkgs/tools/graphics/realesrgan-ncnn-vulkan/default.nix
index b41f2cc49d45..2eb5e3d9a1a1 100644
--- a/pkgs/tools/graphics/realesrgan-ncnn-vulkan/default.nix
+++ b/pkgs/tools/graphics/realesrgan-ncnn-vulkan/default.nix
@@ -52,15 +52,18 @@ stdenv.mkDerivation rec {
   '';
 
   installPhase = ''
+    runHook preInstall
     mkdir -p $out/bin $out/share
     cp realesrgan-ncnn-vulkan $out/bin/
     cp -r ${models}/models $out/share
+    runHook postInstall
   '';
 
   meta = with lib; {
     description = "NCNN implementation of Real-ESRGAN. Real-ESRGAN aims at developing Practical Algorithms for General Image Restoration.";
     homepage = "https://github.com/xinntao/Real-ESRGAN-ncnn-vulkan";
     license = licenses.mit;
+    platforms = platforms.unix;
     maintainers = with maintainers; [ tilcreator ];
   };
 }
diff --git a/pkgs/tools/graphics/waifu2x-ncnn-vulkan/default.nix b/pkgs/tools/graphics/waifu2x-ncnn-vulkan/default.nix
index 43a281237888..6358ca43c313 100644
--- a/pkgs/tools/graphics/waifu2x-ncnn-vulkan/default.nix
+++ b/pkgs/tools/graphics/waifu2x-ncnn-vulkan/default.nix
@@ -23,7 +23,9 @@ stdenv.mkDerivation rec {
   sourceRoot = "source/src";
 
   patches = [
+    # Fixes missing target SPIRV-Tools-opt
     ./cmakelists.patch
+    # Load models from $out/share/models instead of $out/bin
     ./models_path.patch
   ];
 
@@ -38,15 +40,18 @@ stdenv.mkDerivation rec {
     ++ lib.optional (!stdenv.isDarwin) libgcc;
 
   installPhase = ''
+    runHook preInstall
     mkdir -p $out/bin $out/share
     install -Dm555 waifu2x-ncnn-vulkan $out/bin/
     cp -r ${src}/models $out/share
+    runHook postInstall
   '';
 
   meta = with lib; {
     description = "NCNN implementation of waifu2x converter";
     homepage = "https://github.com/nihui/waifu2x-ncnn-vulkan";
     license = licenses.mit;
+    platforms = platforms.unix;
     maintainers = with maintainers; [ chuangzhu ];
   };
 }
