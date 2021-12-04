From: "Kanashimia" <chad@redpilled.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] blender: introduce optional wayland support
Date: Sat, 04 Dec 2021 03:59:44 +0000
Message-ID: <148550.patch.4b0734540c23@nixpkgs.nixlore.dev>
In-Reply-To: <148550@nixpkgs.nixlore.dev>
References: <148550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148550/commits/4b0734540c23a9ce3b23b3b3b68e337ce4ddc678
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/blender/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
index 6079df7727ef..10d17d8909ee 100644
--- a/pkgs/applications/misc/blender/default.nix
+++ b/pkgs/applications/misc/blender/default.nix
@@ -25,6 +25,9 @@
 
 , spaceNavSupport ? stdenv.isLinux
 , libspnav
+
+, waylandSupport ? false
+, dbus, libffi, libxkbcommon, pkg-config, wayland, wayland-protocols
 }:
 
 let
@@ -65,6 +68,9 @@ stdenv.mkDerivation rec {
     llvmPackages.openmp Cocoa CoreGraphics ForceFeedback SDL
     OpenAL OpenGL
   ]
+  ++ lib.optionals waylandSupport [
+    dbus libffi libxkbcommon pkg-config wayland wayland-protocols
+  ]
   ++ lib.optionals jackaudioSupport [ libjack2 ]
   ++ lib.optionals cudaSupport [ cudatoolkit_11 ]
   ++ lib.optionals colladaSupport [ opencollada ]
@@ -106,6 +112,7 @@ stdenv.mkDerivation rec {
   # Clang doesn't support "-export-dynamic"
   ++ lib.optionals stdenv.cc.isClang [ "-DPYTHON_LINKFLAGS=" ]
   ++ lib.optionals jackaudioSupport [ "-DWITH_JACK=ON" ]
+  ++ lib.optionals waylandSupport [ "-DWITH_GHOST_WAYLAND=ON" ]
   ++ lib.optionals cudaSupport [ "-DWITH_CYCLES_CUDA_BINARIES=ON" ];
 
   # Since some dependencies are built with gcc 6, we need gcc 6's libstdc++
