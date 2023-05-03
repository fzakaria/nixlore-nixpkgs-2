From: "rewine" <lhongxu@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cage: upgrade to wlroots 0_15
Date: Wed, 03 May 2023 17:49:31 +0000
Message-ID: <229711.patch.6cebe301faca@nixpkgs.nixlore.dev>
In-Reply-To: <229711@nixpkgs.nixlore.dev>
References: <229711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229711/commits/6cebe301faca42a45f2ad8f15385ba50d0a2553d
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/cage/default.nix          | 26 ++++++++++++++++++-
 pkgs/top-level/all-packages.nix               |  4 +--
 2 files changed, 26 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/window-managers/cage/default.nix b/pkgs/applications/window-managers/cage/default.nix
index c1ef0a7fd268..9034d8815f1b 100644
--- a/pkgs/applications/window-managers/cage/default.nix
+++ b/pkgs/applications/window-managers/cage/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub
+{ lib, stdenv, fetchFromGitHub, fetchpatch
 , meson, ninja, pkg-config, wayland-scanner, scdoc, makeWrapper
 , wlroots, wayland, wayland-protocols, pixman, libxkbcommon
 , systemd, libGL, libX11, mesa
@@ -17,6 +17,30 @@ stdenv.mkDerivation rec {
     sha256 = "0vm96gxinhy48m3x9p1sfldyd03w3gk6iflb7n9kn06j1vqyswr6";
   };
 
+  patches = [
+    # The following 4 patches add support for wlroots 0.15.0
+    (fetchpatch {
+      name = "0001-allow-using-subproject-for-wlroots.patch";
+      url = "https://github.com/cage-kiosk/cage/commit/1a3ab3eb3ad0f4a1addb8f9a9427d8b369b19511.patch";
+      sha256 = "sha256-+j8wy3P+JbKQ+qGWvtnG4/eig4hnm+pv2wU9i5ju3hw=";
+    })
+    (fetchpatch {
+      name = "0002-move-to-gitHub-actions.patch";
+      url = "https://github.com/cage-kiosk/cage/commit/8385b62a9b31028fa356cc4130baebc8b6f4adec.patch";
+      sha256 = "sha256-7ihh/qH0JivsN2R1HWYTUwipMRI2JqraWBZzo57C9RU=";
+    })
+    (fetchpatch {
+      name = "0003-tune-compiler-options.patch";
+      url = "https://github.com/cage-kiosk/cage/commit/388d60d6b88733330fb83dd440051ee805cc7ec7.patch";
+      sha256 = "sha256-3wqbz6SnFam7XmmhZQYDYAz82Z/o4V4asRUKQfawddY=";
+    })
+    (fetchpatch {
+      name = "0004-upgrade-to-wlroots-0_15.patch";
+      url = "https://github.com/cage-kiosk/cage/commit/395189fb051ed722c7b10b6cb11caa8f6904079c.patch";
+      sha256 = "sha256-98DXunJO5760KXFwz1yjd6k1mZ6Updm3M+EYAhj5dm8=";
+    })
+  ];
+
   depsBuildBuild = [
     pkg-config
   ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 227db0bd3009..6c34edd976ca 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29433,9 +29433,7 @@ with pkgs;
 
   cardo = callPackage ../data/fonts/cardo { };
 
-  cage = callPackage ../applications/window-managers/cage {
-    wlroots = wlroots_0_14;
-  };
+  cage = callPackage ../applications/window-managers/cage { };
 
   calf = callPackage ../applications/audio/calf {
       inherit (gnome2) libglade;
