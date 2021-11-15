From: "Uri Baghin" <uri@canva.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovide: fix build on darwin
Date: Mon, 15 Nov 2021 00:12:39 +0000
Message-ID: <146052.patch.0de84bfa7496@nixpkgs.nixlore.dev>
In-Reply-To: <146052@nixpkgs.nixlore.dev>
References: <146052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146052/commits/0de84bfa74966331695200bf2539a9528a763abe
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/neovim/neovide/default.nix        | 23 +++++++++++++++++++
 .../rust/default-crate-overrides.nix          |  4 ++++
 pkgs/top-level/all-packages.nix               | 13 ++++++++++-
 3 files changed, 39 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/neovim/neovide/default.nix b/pkgs/applications/editors/neovim/neovide/default.nix
index c2a696cd425b..bb30abb9c71f 100644
--- a/pkgs/applications/editors/neovim/neovide/default.nix
+++ b/pkgs/applications/editors/neovim/neovide/default.nix
@@ -20,7 +20,18 @@
 , stdenv
 , enableWayland ? stdenv.isLinux
 , wayland
+, xcbuild
 , xorg
+# Apple frameworks
+, AppKit
+, ApplicationServices
+, Carbon
+, CoreFoundation
+, CoreGraphics
+, CoreVideo
+, Foundation
+, OpenGL
+, QuartzCore
 }:
 rustPlatform.buildRustPackage rec {
   pname = "neovide";
@@ -73,6 +84,8 @@ rustPlatform.buildRustPackage rec {
     makeWrapper
     python2 # skia-bindings
     llvmPackages.clang # skia
+  ] ++ lib.optionals stdenv.isDarwin [
+    xcbuild
   ];
 
   # All tests passes but at the end cargo prints for unknown reason:
@@ -96,6 +109,16 @@ rustPlatform.buildRustPackage rec {
         }))
       ];
     }))
+  ] ++ lib.optionals stdenv.isDarwin [
+    AppKit
+    ApplicationServices
+    Carbon
+    CoreFoundation
+    CoreGraphics
+    CoreVideo
+    Foundation
+    OpenGL
+    QuartzCore
   ];
 
   postFixup = let
diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
index 841cad09efa1..4360436bbfa9 100644
--- a/pkgs/build-support/rust/default-crate-overrides.nix
+++ b/pkgs/build-support/rust/default-crate-overrides.nix
@@ -212,6 +212,10 @@ in
     buildInputs = [ freetype ];
   };
 
+  skia-bindings = attrs: {
+    nativeBuildInputs = lib.optionals stdenv.isDarwin [ xcbuild ];
+  };
+
   thrussh-libsodium = attrs: {
     nativeBuildInputs = [ pkg-config ];
     buildInputs = [ libsodium ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d2241133672a..5c2da7ff2cef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28673,7 +28673,18 @@ with pkgs;
 
   gnvim = callPackage ../applications/editors/neovim/gnvim/wrapper.nix { };
 
-  neovide = callPackage ../applications/editors/neovim/neovide { };
+  neovide = callPackage ../applications/editors/neovim/neovide {
+    inherit (darwin.apple_sdk.frameworks)
+      AppKit
+      ApplicationServices
+      Carbon
+      CoreFoundation
+      CoreGraphics
+      CoreVideo
+      Foundation
+      OpenGL
+      QuartzCore;
+  };
 
   neovim-remote = callPackage ../applications/editors/neovim/neovim-remote.nix { };
 
