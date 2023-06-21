From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gamescope: fix cross compilation, set strictDeps
Date: Wed, 21 Jun 2023 09:11:35 +0000
Message-ID: <238923.patch.f1a0ab460bf7@nixpkgs.nixlore.dev>
In-Reply-To: <238923@nixpkgs.nixlore.dev>
References: <238923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238923/commits/f1a0ab460bf7b5200915407aeff055916a2c25eb
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/window-managers/gamescope/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/gamescope/default.nix b/pkgs/applications/window-managers/gamescope/default.nix
index cd8c6e6806ed..319cc81fe9bc 100644
--- a/pkgs/applications/window-managers/gamescope/default.nix
+++ b/pkgs/applications/window-managers/gamescope/default.nix
@@ -9,6 +9,7 @@
 , vulkan-loader
 , vulkan-headers
 , wayland
+, wayland-scanner
 , wayland-protocols
 , libxkbcommon
 , libcap
@@ -79,10 +80,18 @@ stdenv.mkDerivation {
     })
   ];
 
+  strictDeps = true;
+
+  depsBuildBuild = [
+    pkg-config
+  ];
+
   nativeBuildInputs = [
     meson
     pkg-config
     ninja
+    wayland-scanner
+    glslang
     makeBinaryWrapper
   ];
 
@@ -100,7 +109,6 @@ stdenv.mkDerivation {
     libliftoff
     vulkan-loader
     vulkan-headers
-    glslang
     SDL2
     wayland
     wayland-protocols
