From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onagre: fix add dependencies and wrap binary
Date: Tue, 30 May 2023 21:54:08 +0000
Message-ID: <235072.patch.c61d452bd4f7@nixpkgs.nixlore.dev>
In-Reply-To: <235072@nixpkgs.nixlore.dev>
References: <235072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235072/commits/c61d452bd4f76613234a98ca2929a5cb3f2b49f8
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: #230604
---
 pkgs/applications/misc/onagre/default.nix | 50 +++++++++++++++++++++--
 1 file changed, 46 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/onagre/default.nix b/pkgs/applications/misc/onagre/default.nix
index 1b39cf45eeae..903c8d48b31d 100644
--- a/pkgs/applications/misc/onagre/default.nix
+++ b/pkgs/applications/misc/onagre/default.nix
@@ -4,9 +4,18 @@
 , cmake
 , pkgconf
 , freetype
+, fontconfig
 , expat
+, pop-launcher
+, libGL
+, libglvnd
+, libxkbcommon
+, xorg
+, makeWrapper
+, vulkan-loader
+, papirus-icon-theme
+, wayland
 }:
-
 rustPlatform.buildRustPackage rec {
   pname = "onagre";
   version = "1.0.0-alpha.0";
@@ -25,10 +34,43 @@ rustPlatform.buildRustPackage rec {
     };
   };
 
-  cargoSha256 = "sha256-IOhAGrAiT2mnScNP7k7XK9CETUr6BjGdQVdEUvTYQT4=";
+  nativeBuildInputs = [
+    cmake
+    pkgconf
+    makeWrapper
+  ];
+  buildInputs =
+    [
+      freetype
+      fontconfig
+      expat
+      libGL
+      libglvnd
+      libxkbcommon
+    ]
+    ++ (
+      with xorg; [
+        libX11
+        libXcursor
+        libXi
+        libXrandr
+        libxcb
+      ]
+    );
 
-  nativeBuildInputs = [ cmake pkgconf ];
-  buildInputs = [ freetype expat ];
+  postInstall = ''
+    wrapProgram "$out/bin/${pname}" \
+      --prefix PATH : "${lib.makeBinPath [ pop-launcher ]}" \
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          wayland
+          libxkbcommon
+          vulkan-loader
+          libGL
+        ]
+      } \
+      --suffix XDG_DATA_DIRS : "${papirus-icon-theme}/share"
+  '';
 
   meta = with lib; {
     description = "A general purpose application launcher for X and wayland inspired by rofi/wofi and alfred";
