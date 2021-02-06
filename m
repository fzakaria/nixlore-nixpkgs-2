From: "Daniel Wilson-Thomas" <daniel@mojotech.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] nixos/dunst: Suppress icon path warning if there is no icon path
Date: Sat, 06 Feb 2021 06:14:55 +0000
Message-ID: <112100.patch.14fa9cccc7bf@nixpkgs.nixlore.dev>
In-Reply-To: <112100@nixpkgs.nixlore.dev>
References: <112100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112100/commits/14fa9cccc7bf5011263ac9a360e0f009614618e9
X-GitHub-Login: RocketPuppy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is suppressed by simply not specifying an icon path.
---
 nixos/modules/services/x11/dunst.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/x11/dunst.nix b/nixos/modules/services/x11/dunst.nix
index 1bf5f95f66cf..9162fe698e94 100644
--- a/nixos/modules/services/x11/dunst.nix
+++ b/nixos/modules/services/x11/dunst.nix
@@ -124,11 +124,11 @@ config =
     } // cfg.rules;
 
     iconPath = concatStringsSep ":" cfg.iconDirs;
+    iconArg = if lib.stringLength iconPath == 0 then [] else [ "-icon_path" iconPath ];
 
     dunst-args = [
       "-config" (pkgs.writeText "dunstrc" dunstConfig)
-      "-icon_path" iconPath
-    ] ++ cfg.extraArgs;
+    ] ++ iconArg ++ cfg.extraArgs;
 
   in mkIf cfg.enable {
 
