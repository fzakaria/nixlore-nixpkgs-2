From: "Chuang Zhu" <git@chuang.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] {realcugan,waifu2x}-ncnn-vulkan: use symlinks instead of a patch
Date: Sat, 23 Jul 2022 08:01:19 +0000
Message-ID: <182551.patch.e0828f4f9d2a@nixpkgs.nixlore.dev>
In-Reply-To: <182551@nixpkgs.nixlore.dev>
References: <182551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182551/commits/e0828f4f9d2acc2069c59f914b747b0635099240
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/realcugan-ncnn-vulkan/default.nix      |  9 +++++----
 .../realcugan-ncnn-vulkan/models_path.patch         | 13 -------------
 pkgs/tools/graphics/waifu2x-ncnn-vulkan/default.nix |  9 +++++----
 .../graphics/waifu2x-ncnn-vulkan/models_path.patch  | 13 -------------
 4 files changed, 10 insertions(+), 34 deletions(-)
 delete mode 100644 pkgs/tools/graphics/realcugan-ncnn-vulkan/models_path.patch
 delete mode 100644 pkgs/tools/graphics/waifu2x-ncnn-vulkan/models_path.patch

diff --git a/pkgs/tools/graphics/realcugan-ncnn-vulkan/default.nix b/pkgs/tools/graphics/realcugan-ncnn-vulkan/default.nix
index 2cd33ef90aa4..3b3ad0b59afd 100644
--- a/pkgs/tools/graphics/realcugan-ncnn-vulkan/default.nix
+++ b/pkgs/tools/graphics/realcugan-ncnn-vulkan/default.nix
@@ -25,8 +25,6 @@ stdenv.mkDerivation rec {
   patches = [
     # Fixes missing target SPIRV-Tools-opt
     ./cmakelists.patch
-    # Load models from $out/share/models instead of $out/bin
-    ./models_path.patch
   ];
 
   cmakeFlags = [
@@ -41,9 +39,12 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     runHook preInstall
-    mkdir -p $out/bin $out/share
-    install -Dm555 realcugan-ncnn-vulkan $out/bin/
+    # The models are expected to be next to the executable, so symlink the binary as to not pollute `$out/bin`.
+    mkdir -p $out/bin $out/share $out/opt
+    install -Dm755 realcugan-ncnn-vulkan $out/opt
+    ln -s $out/opt/realcugan-ncnn-vulkan $out/bin
     cp -r ${src}/models $out/share
+    ln -s $out/share/models/* $out/opt
     runHook postInstall
   '';
 
diff --git a/pkgs/tools/graphics/realcugan-ncnn-vulkan/models_path.patch b/pkgs/tools/graphics/realcugan-ncnn-vulkan/models_path.patch
deleted file mode 100644
index 4a5275ba33b7..000000000000
--- a/pkgs/tools/graphics/realcugan-ncnn-vulkan/models_path.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/filesystem_utils.h b/filesystem_utils.h
-index fdf172c..0728ae2 100644
---- a/filesystem_utils.h
-+++ b/filesystem_utils.h
-@@ -169,7 +169,7 @@ static path_t sanitize_filepath(const path_t& path)
-     if (filepath_is_readable(path))
-         return path;
- 
--    return get_executable_directory() + path;
-+    return get_executable_directory() + "../share/models/" + path;
- }
- 
- #endif // FILESYSTEM_UTILS_H
diff --git a/pkgs/tools/graphics/waifu2x-ncnn-vulkan/default.nix b/pkgs/tools/graphics/waifu2x-ncnn-vulkan/default.nix
index 6358ca43c313..9d116f77de4e 100644
--- a/pkgs/tools/graphics/waifu2x-ncnn-vulkan/default.nix
+++ b/pkgs/tools/graphics/waifu2x-ncnn-vulkan/default.nix
@@ -25,8 +25,6 @@ stdenv.mkDerivation rec {
   patches = [
     # Fixes missing target SPIRV-Tools-opt
     ./cmakelists.patch
-    # Load models from $out/share/models instead of $out/bin
-    ./models_path.patch
   ];
 
   cmakeFlags = [
@@ -41,9 +39,12 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     runHook preInstall
-    mkdir -p $out/bin $out/share
-    install -Dm555 waifu2x-ncnn-vulkan $out/bin/
+    # The models are expected to be next to the executable, so symlink the binary as to not pollute `$out/bin`.
+    mkdir -p $out/bin $out/share $out/opt
+    install -Dm755 waifu2x-ncnn-vulkan $out/opt
+    ln -s $out/opt/waifu2x-ncnn-vulkan $out/bin
     cp -r ${src}/models $out/share
+    ln -s $out/share/models/* $out/opt
     runHook postInstall
   '';
 
diff --git a/pkgs/tools/graphics/waifu2x-ncnn-vulkan/models_path.patch b/pkgs/tools/graphics/waifu2x-ncnn-vulkan/models_path.patch
deleted file mode 100644
index 4a5275ba33b7..000000000000
--- a/pkgs/tools/graphics/waifu2x-ncnn-vulkan/models_path.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/filesystem_utils.h b/filesystem_utils.h
-index fdf172c..0728ae2 100644
---- a/filesystem_utils.h
-+++ b/filesystem_utils.h
-@@ -169,7 +169,7 @@ static path_t sanitize_filepath(const path_t& path)
-     if (filepath_is_readable(path))
-         return path;
- 
--    return get_executable_directory() + path;
-+    return get_executable_directory() + "../share/models/" + path;
- }
- 
- #endif // FILESYSTEM_UTILS_H
