From: "Jade" <jade@bytes.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] nixos/nextcloud: DAV .well-known redirect fix
Date: Sat, 13 Mar 2021 09:16:09 +0000
Message-ID: <116157.patch.3fc5151d570c@nixpkgs.nixlore.dev>
In-Reply-To: <116157@nixpkgs.nixlore.dev>
References: <116157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116157/commits/3fc5151d570c1fceb5b0b780d1ca3ba5446e8202
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f83d4f86d500ab28c5e40edbb7ad56b3f8405cbd)
---
 nixos/modules/services/web-apps/nextcloud.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 135723196fc8..95066fc11f34 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -593,6 +593,7 @@ in {
           "^~ /.well-known" = {
             priority = 210;
             extraConfig = ''
+              absolute_redirect off;
               location = /.well-known/carddav {
                 return 301 /remote.php/dav;
               }
