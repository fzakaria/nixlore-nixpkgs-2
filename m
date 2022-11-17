From: "atha" <74566464+Pandademic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hopefully fix editorconfig
Date: Thu, 17 Nov 2022 23:45:26 +0000
Message-ID: <201698.patch.5f19c9079b8b@nixpkgs.nixlore.dev>
In-Reply-To: <201698@nixpkgs.nixlore.dev>
References: <201698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201698/commits/5f19c9079b8bc7cf4d6bd2a5bf0d1bc1da2b9c27
X-GitHub-Login: Pandademic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wlroots/0.16.nix | 1 -
 pkgs/top-level/all-packages.nix             | 2 +-
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/wlroots/0.16.nix b/pkgs/development/libraries/wlroots/0.16.nix
index 51762c019ac3..715dc39722ba 100644
--- a/pkgs/development/libraries/wlroots/0.16.nix
+++ b/pkgs/development/libraries/wlroots/0.16.nix
@@ -41,7 +41,6 @@ stdenv.mkDerivation rec {
 
   patchPhase = ''
     a=$(ls /nix/store | grep hwdata | tail -n 1 )
-    
     substituteInPlace backend/drm/meson.build --replace  "/usr/share/hwdata/pnp.ids" "/nix/store/$a/share/hwdata/pnp.ids"
   '';
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 221e625684ff..ee9e53e48877 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29401,7 +29401,7 @@ with pkgs;
   wlroots_0_14 = callPackage ../development/libraries/wlroots/0.14.nix { };
   wlroots_0_15 = callPackage ../development/libraries/wlroots/0.15.nix { };
   wlroots_0_16 = callPackage ../development/libraries/wlroots/0.16.nix { };
-    
+  
   sway-unwrapped = callPackage ../applications/window-managers/sway { };
   sway = callPackage ../applications/window-managers/sway/wrapper.nix { };
   swaybg = callPackage ../applications/window-managers/sway/bg.nix { };
