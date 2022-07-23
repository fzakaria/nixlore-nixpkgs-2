From: "Chuang Zhu" <git@chuang.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] realcugan-ncnn-vulkan: init at 20220318
Date: Sat, 23 Jul 2022 08:01:16 +0000
Message-ID: <182551.patch.973a571f2764@nixpkgs.nixlore.dev>
In-Reply-To: <182551@nixpkgs.nixlore.dev>
References: <182551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182551/commits/973a571f2764c032a49d27683cb9f3aca7122268
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../realcugan-ncnn-vulkan/cmakelists.patch    | 13 +++++
 .../realcugan-ncnn-vulkan/default.nix         | 52 +++++++++++++++++++
 .../realcugan-ncnn-vulkan/models_path.patch   | 13 +++++
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 80 insertions(+)
 create mode 100644 pkgs/tools/graphics/realcugan-ncnn-vulkan/cmakelists.patch
 create mode 100644 pkgs/tools/graphics/realcugan-ncnn-vulkan/default.nix
 create mode 100644 pkgs/tools/graphics/realcugan-ncnn-vulkan/models_path.patch

diff --git a/pkgs/tools/graphics/realcugan-ncnn-vulkan/cmakelists.patch b/pkgs/tools/graphics/realcugan-ncnn-vulkan/cmakelists.patch
new file mode 100644
index 000000000000..65aa73daf5ca
--- /dev/null
+++ b/pkgs/tools/graphics/realcugan-ncnn-vulkan/cmakelists.patch
@@ -0,0 +1,13 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 6b73e42..95a7efd 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -68,6 +68,8 @@ if(USE_SYSTEM_NCNN)
+             include("${GLSLANG_TARGET_DIR}/HLSLTargets.cmake")
+         endif()
+         include("${GLSLANG_TARGET_DIR}/glslangTargets.cmake")
++        include("${GLSLANG_TARGET_DIR}/SPIRV-Tools/SPIRV-ToolsTarget.cmake")
++        include("${GLSLANG_TARGET_DIR}/SPIRV-Tools-opt/SPIRV-Tools-optTargets.cmake")
+         include("${GLSLANG_TARGET_DIR}/SPIRVTargets.cmake")
+ 
+         if (NOT TARGET glslang OR NOT TARGET SPIRV)
diff --git a/pkgs/tools/graphics/realcugan-ncnn-vulkan/default.nix b/pkgs/tools/graphics/realcugan-ncnn-vulkan/default.nix
new file mode 100644
index 000000000000..a0ad1a946121
--- /dev/null
+++ b/pkgs/tools/graphics/realcugan-ncnn-vulkan/default.nix
@@ -0,0 +1,52 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, vulkan-headers
+, vulkan-loader
+, glslang
+, libgcc
+, libwebp
+, ncnn
+}:
+
+stdenv.mkDerivation rec {
+  pname = "realcugan-ncnn-vulkan";
+  version = "20220318";
+
+  src = fetchFromGitHub {
+    owner = "nihui";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-pmh73rBRLRpHy0uNgiAM9Y04GGEhEbR5M13oTf1kOYI=";
+  };
+  sourceRoot = "source/src";
+
+  patches = [
+    ./cmakelists.patch
+    ./models_path.patch
+  ];
+
+  cmakeFlags = [
+    "-DUSE_SYSTEM_NCNN=1"
+    "-DUSE_SYSTEM_WEBP=1"
+    "-DGLSLANG_TARGET_DIR=${glslang}/lib/cmake"
+  ];
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ vulkan-headers vulkan-loader glslang libwebp ncnn ]
+    ++ lib.optional (!stdenv.isDarwin) libgcc;
+
+  installPhase = ''
+    mkdir -p $out/bin $out/share
+    install -Dm555 realcugan-ncnn-vulkan $out/bin/
+    cp -r ${src}/models $out/share
+  '';
+
+  meta = with lib; {
+    description = "NCNN implementation of Real-CUGAN converter";
+    homepage = "https://github.com/nihui/realcugan-ncnn-vulkan";
+    license = licenses.mit;
+    maintainers = with maintainers; [ chuangzhu ];
+  };
+}
diff --git a/pkgs/tools/graphics/realcugan-ncnn-vulkan/models_path.patch b/pkgs/tools/graphics/realcugan-ncnn-vulkan/models_path.patch
new file mode 100644
index 000000000000..4a5275ba33b7
--- /dev/null
+++ b/pkgs/tools/graphics/realcugan-ncnn-vulkan/models_path.patch
@@ -0,0 +1,13 @@
+diff --git a/filesystem_utils.h b/filesystem_utils.h
+index fdf172c..0728ae2 100644
+--- a/filesystem_utils.h
++++ b/filesystem_utils.h
+@@ -169,7 +169,7 @@ static path_t sanitize_filepath(const path_t& path)
+     if (filepath_is_readable(path))
+         return path;
+ 
+-    return get_executable_directory() + path;
++    return get_executable_directory() + "../share/models/" + path;
+ }
+ 
+ #endif // FILESYSTEM_UTILS_H
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 480c5ab77043..988762fa09a8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10062,6 +10062,8 @@ with pkgs;
 
   real_time_config_quick_scan = callPackage ../applications/audio/real_time_config_quick_scan { };
 
+  realcugan-ncnn-vulkan = callPackage ../tools/graphics/realcugan-ncnn-vulkan { };
+
   realesrgan-ncnn-vulkan = callPackage ../tools/graphics/realesrgan-ncnn-vulkan { };
 
   react-native-debugger = callPackage ../development/tools/react-native-debugger { };
