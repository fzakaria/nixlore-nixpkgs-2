From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: enable wayland
Date: Tue, 02 May 2023 23:48:00 +0000
Message-ID: <228061.c1532287469@nixpkgs.nixlore.dev>
In-Reply-To: <228061@nixpkgs.nixlore.dev>
References: <228061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228061#issuecomment-1532287469
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the darwin build on master is pretty broken. The patch fails to apply, but fixing that it’s unable to find USD lib …I haven’t looked to deeply yet (not sure I really care enough, may just PR to mark broken update: [pr](https://github.com/NixOS/nixpkgs/pull/229567)). Anyway, suggest this patch as this was enough to at least get it to evaluate on darwin with these changes—without this patch it fails to evaluate at all on this branch (but does eval on master)

```diff
diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
index 8b51e131906..17d271cb4b5 100644
--- a/pkgs/applications/misc/blender/default.nix
+++ b/pkgs/applications/misc/blender/default.nix
@@ -17,7 +17,6 @@
 , libdecor
 , pkg-config
 , libxkbcommon
-#, waylandpp
 , wayland-scanner
 , wayland-protocols
 , wayland
@@ -44,7 +43,8 @@ stdenv.mkDerivation rec {
 
   patches = lib.optional stdenv.isDarwin ./darwin.patch;
 
-  nativeBuildInputs = [ cmake makeWrapper python310Packages.wrapPython llvmPackages.llvm.dev pkg-config wayland-scanner ]
+  nativeBuildInputs = [ cmake makeWrapper python310Packages.wrapPython llvmPackages.llvm.dev pkg-config ]
+    ++ lib.optionals (!stdenv.isDarwin) [ wayland-scanner ]
     ++ lib.optionals cudaSupport [ addOpenGLRunpath ];
   buildInputs =
     [ boost ffmpeg gettext glew ilmbase
@@ -58,10 +58,6 @@ stdenv.mkDerivation rec {
       potrace
       libharu
       libepoxy
-      libdecor
-#      waylandpp
-      wayland
-      wayland-protocols
       libffi
       libxkbcommon
     ]
@@ -70,12 +66,15 @@ stdenv.mkDerivation rec {
       embree
     ]
     ++ (if (!stdenv.isDarwin) then [
+      libdecor
       libXi libX11 libXext libXrender
       libGLU libGL openal
       libXxf86vm
       openxr-loader
       # OpenVDB currently doesn't build on darwin
       openvdb
+      wayland
+      wayland-protocols
     ]
     else [
       llvmPackages.openmp SDL Cocoa CoreGraphics ForceFeedback OpenAL OpenGL
@@ -112,9 +111,6 @@ stdenv.mkDerivation rec {
 
   cmakeFlags =
     [
-      "-DWITH_GHOST_WAYLAND=ON"
-#      "-DWITH_GHOST_WAYLAND_LIBDECOR=ON"
-      "-DWITH_GHOST_WAYLAND_DYNLOAD=OFF"
       "-DWITH_ALEMBIC=ON"
       # Blender supplies its own FindAlembic.cmake (incompatible with the Alembic-supplied config file)
       "-DALEMBIC_INCLUDE_DIR=${lib.getDev alembic}/include"
@@ -144,6 +140,11 @@ stdenv.mkDerivation rec {
     ++ lib.optionals stdenv.hostPlatform.isAarch64 [
       "-DWITH_CYCLES_EMBREE=OFF"
     ]
+    ++ lib.optionals (!stdenv.isDarwin) [
+      "-DWITH_GHOST_WAYLAND=ON"
+#      "-DWITH_GHOST_WAYLAND_LIBDECOR=ON"
+      "-DWITH_GHOST_WAYLAND_DYNLOAD=OFF"
+    ]
     ++ lib.optionals stdenv.isDarwin [
       "-DWITH_CYCLES_OSL=OFF" # requires LLVM
       "-DWITH_OPENVDB=OFF" # OpenVDB currently doesn't build on darwin
```
