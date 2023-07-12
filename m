From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/19] nixos/services/web-apps/wordpress: use writeTextFile derivationArgs.installCheckPhase
Date: Wed, 12 Jul 2023 08:12:11 +0000
Message-ID: <243023.patch.fb0cc41c8831@nixpkgs.nixlore.dev>
In-Reply-To: <243023@nixpkgs.nixlore.dev>
References: <243023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243023/commits/fb0cc41c8831b4dac7bc2ed83e76311549d7b94d
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/wordpress.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
index 0d49f2d92998..3e3d094cf32f 100644
--- a/nixos/modules/services/web-apps/wordpress.nix
+++ b/nixos/modules/services/web-apps/wordpress.nix
@@ -70,7 +70,7 @@ let
         require_once(ABSPATH . 'wp-settings.php');
       ?>
     '';
-    checkPhase = "${pkgs.php81}/bin/php --syntax-check $target";
+    derivationArgs.installCheckPhase = "${pkgs.php81}/bin/php --syntax-check $target";
   };
 
   mkPhpValue = v: let
