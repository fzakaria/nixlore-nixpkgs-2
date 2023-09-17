From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] Allow user to override udisks2 status
Date: Sun, 17 Sep 2023 13:08:30 +0000
Message-ID: <255675.patch.f7181d150dc6@nixpkgs.nixlore.dev>
In-Reply-To: <255675@nixpkgs.nixlore.dev>
References: <255675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255675/commits/f7181d150dc6844f5767c832440f99ad7c07da80
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/dolphin.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/nixos/modules/programs/dolphin.nix b/nixos/modules/programs/dolphin.nix
index b4caf65f029d..d4a552fd2ed0 100644
--- a/nixos/modules/programs/dolphin.nix
+++ b/nixos/modules/programs/dolphin.nix
@@ -83,14 +83,7 @@ in
         "/share/konsole"
       ];
 
-      systemPackages = [
-        pkgs.dolphin-stylized
-        libsForQt5.konsole # for terminal panel
-      ] ++ cfg.extraPackages
-      ++ cfg.stylePackages;
-    };
-
     # for mounting hard drives
-    services.udisks2.enable = true;
+    services.udisks2.enable = lib.mkDefault true;
   };
 }
