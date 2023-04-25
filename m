From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blender: enable wayland
Date: Tue, 25 Apr 2023 02:21:07 +0000
Message-ID: <228061.patch.427de9f36422@nixpkgs.nixlore.dev>
In-Reply-To: <228061@nixpkgs.nixlore.dev>
References: <228061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228061/commits/427de9f3642218089d2f6c1d92880b6c5c9f623b
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/blender/default.nix | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
index df783bdbba5b..8b51e1319061 100644
--- a/pkgs/applications/misc/blender/default.nix
+++ b/pkgs/applications/misc/blender/default.nix
@@ -14,6 +14,14 @@
 , potrace
 , openxr-loader
 , embree, gmp, libharu
+, libdecor
+, pkg-config
+, libxkbcommon
+#, waylandpp
+, wayland-scanner
+, wayland-protocols
+, wayland
+, libffi
 }:
 
 let
@@ -36,7 +44,7 @@ stdenv.mkDerivation rec {
 
   patches = lib.optional stdenv.isDarwin ./darwin.patch;
 
-  nativeBuildInputs = [ cmake makeWrapper python310Packages.wrapPython llvmPackages.llvm.dev ]
+  nativeBuildInputs = [ cmake makeWrapper python310Packages.wrapPython llvmPackages.llvm.dev pkg-config wayland-scanner ]
     ++ lib.optionals cudaSupport [ addOpenGLRunpath ];
   buildInputs =
     [ boost ffmpeg gettext glew ilmbase
@@ -50,6 +58,12 @@ stdenv.mkDerivation rec {
       potrace
       libharu
       libepoxy
+      libdecor
+#      waylandpp
+      wayland
+      wayland-protocols
+      libffi
+      libxkbcommon
     ]
     ++ lib.optionals (!stdenv.isAarch64) [
       openimagedenoise
@@ -98,6 +112,9 @@ stdenv.mkDerivation rec {
 
   cmakeFlags =
     [
+      "-DWITH_GHOST_WAYLAND=ON"
+#      "-DWITH_GHOST_WAYLAND_LIBDECOR=ON"
+      "-DWITH_GHOST_WAYLAND_DYNLOAD=OFF"
       "-DWITH_ALEMBIC=ON"
       # Blender supplies its own FindAlembic.cmake (incompatible with the Alembic-supplied config file)
       "-DALEMBIC_INCLUDE_DIR=${lib.getDev alembic}/include"
