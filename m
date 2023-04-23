From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rofi-wayland: fix cross
Date: Sun, 23 Apr 2023 13:40:42 +0000
Message-ID: <227805.patch.928d7b872d6a@nixpkgs.nixlore.dev>
In-Reply-To: <227805@nixpkgs.nixlore.dev>
References: <227805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227805/commits/928d7b872d6a4dae9518f900bda8c2833adef76e
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/rofi/wayland.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/rofi/wayland.nix b/pkgs/applications/misc/rofi/wayland.nix
index d6e6946af547..dfb096d654d6 100644
--- a/pkgs/applications/misc/rofi/wayland.nix
+++ b/pkgs/applications/misc/rofi/wayland.nix
@@ -2,6 +2,7 @@
 , lib
 , fetchFromGitHub
 , rofi-unwrapped
+, wayland-scanner
 , wayland-protocols
 , wayland
 }:
@@ -18,8 +19,8 @@ rofi-unwrapped.overrideAttrs (oldAttrs: rec {
     sha256 = "sha256-ddKLV7NvqgTQl5YlAEyBK0oalcJsLASK4z3qArQPUDQ=";
   };
 
-  nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ wayland-protocols ];
-  buildInputs = oldAttrs.buildInputs ++ [ wayland ];
+  nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ wayland-scanner ];
+  buildInputs = oldAttrs.buildInputs ++ [ wayland wayland-protocols ];
 
   meta = with lib; {
     description = "Window switcher, run dialog and dmenu replacement for Wayland";
