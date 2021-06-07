From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/geoipupdate: Fix config filename copy-paste fail
Date: Mon, 07 Jun 2021 11:34:34 +0000
Message-ID: <126058.patch.99454b6f77a9@nixpkgs.nixlore.dev>
In-Reply-To: <126058@nixpkgs.nixlore.dev>
References: <126058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126058/commits/99454b6f77a9b8f47b3fcb7c21243658ee986cbc
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/geoipupdate.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/geoipupdate.nix b/nixos/modules/services/misc/geoipupdate.nix
index 5d87be928d98..5f843979e984 100644
--- a/nixos/modules/services/misc/geoipupdate.nix
+++ b/nixos/modules/services/misc/geoipupdate.nix
@@ -119,7 +119,7 @@ in
               };
             };
 
-            geoipupdateConf = pkgs.writeText "discourse.conf" (geoipupdateKeyValue cfg.settings);
+            geoipupdateConf = pkgs.writeText "geoipupdate.conf" (geoipupdateKeyValue cfg.settings);
 
             script = ''
               mkdir -p "${cfg.settings.DatabaseDirectory}"
