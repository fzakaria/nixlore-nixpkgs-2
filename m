From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/zram-generator: drop outdated comments
Date: Sun, 13 Aug 2023 07:41:50 +0000
Message-ID: <248855.patch.e2689c1c98c1@nixpkgs.nixlore.dev>
In-Reply-To: <248855@nixpkgs.nixlore.dev>
References: <248855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248855/commits/e2689c1c98c1d09faf1a2d2af4284d8409e462fc
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/system/zram-generator.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/nixos/modules/services/system/zram-generator.nix b/nixos/modules/services/system/zram-generator.nix
index 3595ba917553..5902eda55696 100644
--- a/nixos/modules/services/system/zram-generator.nix
+++ b/nixos/modules/services/system/zram-generator.nix
@@ -30,10 +30,6 @@ in
       (isModule "ZRAM")
     ];
 
-    # Disabling this for the moment, as it would create and mkswap devices twice,
-    # once in stage 2 boot, and again when the zram-reloader service starts.
-    # boot.kernelModules = [ "zram" ];
-
     systemd.packages = [ cfg.package ];
     systemd.services."systemd-zram-setup@".path = [ pkgs.util-linux ]; # for mkswap
 
