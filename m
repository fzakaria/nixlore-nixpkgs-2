From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yambar: enable strictDeps
Date: Thu, 27 Jul 2023 02:09:24 +0000
Message-ID: <245643.patch.1622ec55b77c@nixpkgs.nixlore.dev>
In-Reply-To: <245643@nixpkgs.nixlore.dev>
References: <245643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245643/commits/1622ec55b77c55906170e458883baf301bc1ebc3
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/yambar/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/yambar/default.nix b/pkgs/applications/misc/yambar/default.nix
index a45586f2b3d0..2cb4cad91d4b 100644
--- a/pkgs/applications/misc/yambar/default.nix
+++ b/pkgs/applications/misc/yambar/default.nix
@@ -50,7 +50,6 @@ stdenv.mkDerivation (finalAttrs: {
     meson
     ninja
     pkg-config
-    scdoc
     wayland-scanner
   ];
 
@@ -63,6 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     pipewire
     pixman
     pulseaudio
+    scdoc
     tllist
     udev
   ] ++ lib.optionals (waylandSupport) [
@@ -75,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     xcbutilwm
   ];
 
-  strictDeps = false;
+  strictDeps = true;
 
   mesonBuildType = "release";
 
