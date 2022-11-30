From: "Raphael Robatsch" <raphael-git@tapesoftware.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins: fix eval error
Date: Wed, 30 Nov 2022 19:56:10 +0000
Message-ID: <203793.patch.976b6fe047bf@nixpkgs.nixlore.dev>
In-Reply-To: <203793@nixpkgs.nixlore.dev>
References: <203793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203793/commits/976b6fe047bfd2662ddb728d2fc870323762fc32
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/obs-studio/plugins/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/default.nix b/pkgs/applications/video/obs-studio/plugins/default.nix
index d1a3cc988a50..dda984154dd5 100644
--- a/pkgs/applications/video/obs-studio/plugins/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/default.nix
@@ -1,4 +1,4 @@
-{ callPackage, qt6Packages, pkgsi686Linux }:
+{ lib, callPackage, qt6Packages, pkgsi686Linux, config }:
 
 # When adding new plugins:
 # - Respect alphabetical order. On diversion, file a PR.
@@ -32,7 +32,8 @@
     obs-vkcapture32 = pkgsi686Linux.obs-studio-plugins.obs-vkcapture;
   };
 
-  obs-websocket = throw "obs-websocket has been removed: Functionality has been integrated into obs-studio itself.";
-
   wlrobs = callPackage ./wlrobs.nix { };
+
+} // lib.optionalAttrs config.allowAliases {
+  obs-websocket = throw "obs-websocket has been removed: Functionality has been integrated into obs-studio itself.";
 }
