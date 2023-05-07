From: "Lena Fuhrimann" <6780471+cloudlena@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add Hyprland to GnuPG configuration for default Pinentry flavor
Date: Sun, 07 May 2023 21:37:11 +0000
Message-ID: <230578.patch.5a853513f76f@nixpkgs.nixlore.dev>
In-Reply-To: <230578@nixpkgs.nixlore.dev>
References: <230578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230578/commits/5a853513f76f6ebb98c38c9e34e436a266539637
X-GitHub-Login: cloudlena
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/gnupg.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/gnupg.nix b/nixos/modules/programs/gnupg.nix
index cb8d0ecff4cb..15030ea4a9d1 100644
--- a/nixos/modules/programs/gnupg.nix
+++ b/nixos/modules/programs/gnupg.nix
@@ -14,7 +14,7 @@ let
       "qt"
     else if xserverCfg.desktopManager.xfce.enable then
       "gtk2"
-    else if xserverCfg.enable || config.programs.sway.enable then
+    else if xserverCfg.enable || config.programs.sway.enable || config.programs.hyprland.enable then
       "gnome3"
     else
       "curses";
