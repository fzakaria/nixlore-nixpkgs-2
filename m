From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/qtile: expose package option
Date: Tue, 05 Apr 2022 17:44:33 +0000
Message-ID: <167381.patch.f8002a6687c5@nixpkgs.nixlore.dev>
In-Reply-To: <167381@nixpkgs.nixlore.dev>
References: <167381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167381/commits/f8002a6687c52288f1f0796a5c757d5ab515afa0
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/window-managers/qtile.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/x11/window-managers/qtile.nix b/nixos/modules/services/x11/window-managers/qtile.nix
index 8ac3a1c86bd6..4d455fdf7b2d 100644
--- a/nixos/modules/services/x11/window-managers/qtile.nix
+++ b/nixos/modules/services/x11/window-managers/qtile.nix
@@ -7,15 +7,17 @@ let
 in
 
 {
-  options = {
-    services.xserver.windowManager.qtile.enable = mkEnableOption "qtile";
+  options.services.xserver.windowManager.qtile = {
+    enable = mkEnableOption "qtile";
+
+    package = mkPackageOption pkgs "qtile" { };
   };
 
   config = mkIf cfg.enable {
     services.xserver.windowManager.session = [{
       name = "qtile";
       start = ''
-        ${pkgs.qtile}/bin/qtile start &
+        ${cfg.package}/bin/qtile start &
         waitPID=$!
       '';
     }];
@@ -24,7 +26,7 @@ in
       # pkgs.qtile is currently a buildenv of qtile and its dependencies.
       # For userland commands, we want the underlying package so that
       # packages such as python don't bleed into userland and overwrite intended behavior.
-      (pkgs.qtile.unwrapped or pkgs.qtile)
+      (cfg.package.unwrapped or cfg.package)
     ];
   };
 }
