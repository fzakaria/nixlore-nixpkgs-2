From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vengi-tools: 0.0.14 -> 0.0.16
Date: Tue, 28 Dec 2021 15:25:42 +0000
Message-ID: <152461.patch.31628e78179c@nixpkgs.nixlore.dev>
In-Reply-To: <152461@nixpkgs.nixlore.dev>
References: <152461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152461/commits/31628e78179cdb79806cd6a9311f106c9c088847
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/vengi-tools/default.nix          | 23 +++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/vengi-tools/default.nix b/pkgs/applications/graphics/vengi-tools/default.nix
index 00b3d80adf04..d8e9ed45041e 100644
--- a/pkgs/applications/graphics/vengi-tools/default.nix
+++ b/pkgs/applications/graphics/vengi-tools/default.nix
@@ -2,6 +2,7 @@
 , stdenv
 , fetchFromGitHub
 , fetchurl
+, writeText
 
 , cmake
 , pkg-config
@@ -39,13 +40,13 @@ let cmake3_22 = cmake.overrideAttrs (old: {
 
 in stdenv.mkDerivation rec {
   pname = "vengi-tools";
-  version = "0.0.14";
+  version = "0.0.16";
 
   src = fetchFromGitHub {
     owner = "mgerhardy";
     repo = "engine";
     rev = "v${version}";
-    sha256 = "sha256-v82hKskTSwM0NDgLVHpHZNRQW6tWug4pPIt91MrUwUo=";
+    sha256 = "sha256-JB5zvrPy9XKB74/LvBF+jfXY5Kc+yqN2YrDcVQPB3wA=";
   };
 
   nativeBuildInputs = [
@@ -72,6 +73,24 @@ in stdenv.mkDerivation rec {
     ++ lib.optionals stdenv.isDarwin [ Carbon OpenCL ]
     ++ lib.optional (!stdenv.isDarwin) opencl-headers;
 
+  # Patch from the project's author for fixing an issue with AnimationShaders.h
+  # not being included when turning off some components
+  patches = [(writeText "vengi-tools-fix-build.patch" ''
+    diff --git a/src/modules/voxelworldrender/CMakeLists.txt b/src/modules/voxelworldrender/CMakeLists.txt
+    index aebe5f97b..903e62b37 100644
+    --- a/src/modules/voxelworldrender/CMakeLists.txt
+    +++ b/src/modules/voxelworldrender/CMakeLists.txt
+    @@ -27,7 +27,7 @@ set(FILES
+            voxel/models/plants/3.qb
+            voxel/models/plants/4.qb
+    )
+    -engine_add_module(TARGET ''${LIB} SRCS ''${SRCS} ''${SRCS_SHADERS} FILES ''${FILES} DEPENDENCIES frontend voxelrender)
+    +engine_add_module(TARGET ''${LIB} SRCS ''${SRCS} ''${SRCS_SHADERS} FILES ''${FILES} DEPENDENCIES animation frontend voxelrender)
+    generate_shaders(''${LIB} world water postprocess)
+
+    set(TEST_SRCS
+  '')];
+
   cmakeFlags = [
     # Disable tests due to a problem in linking gtest:
     # ld: /build/vengi-tests-core.LDHlV1.ltrans0.ltrans.o: in function `main':
