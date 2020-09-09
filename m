From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/cinnamon: add warpinator & blueberry pkgs
Date: Wed, 09 Sep 2020 21:56:38 +0000
Message-ID: <97604.patch.03c54b978f56@nixpkgs.nixlore.dev>
In-Reply-To: <97604@nixpkgs.nixlore.dev>
References: <97604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97604/commits/03c54b978f56af9918e7cf1f8ed4b05fd2b40018
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8c4dd13e3feaa103083fcd06dfca563e7db74272)
---
 nixos/modules/services/x11/desktop-managers/cinnamon.nix | 4 ++--
 pkgs/desktops/cinnamon/default.nix                       | 1 +
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
index a9c059125e8d..a404143a03d4 100644
--- a/nixos/modules/services/x11/desktop-managers/cinnamon.nix
+++ b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
@@ -193,8 +193,8 @@ in
 
       environment.systemPackages = (with pkgs // pkgs.gnome3 // pkgs.cinnamon; pkgs.gnome3.removePackagesByName [
         # cinnamon team apps
-        # warp
-        # blueberry
+        blueberry
+        warpinator
 
         # external apps shipped with linux-mint
         hexchat
diff --git a/pkgs/desktops/cinnamon/default.nix b/pkgs/desktops/cinnamon/default.nix
index 00029bb1fc45..68ccd76211d2 100644
--- a/pkgs/desktops/cinnamon/default.nix
+++ b/pkgs/desktops/cinnamon/default.nix
@@ -12,6 +12,7 @@ lib.makeScope pkgs.newScope (self: with self; {
     installPhase = "mv svg $out/share/iso-flags-svg";
   });
 
+  # blueberry -> pkgs/tools/bluetooth/blueberry/default.nix
   cinnamon-common = callPackage ./cinnamon-common { };
   cinnamon-control-center = callPackage ./cinnamon-control-center { };
   cinnamon-desktop = callPackage ./cinnamon-desktop { };
