From: "Jade" <jade@bytes.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Nextcloud redirect fix
Date: Tue, 16 Feb 2021 17:03:15 +0000
Message-ID: <113323.patch.f83d4f86d500@nixpkgs.nixlore.dev>
In-Reply-To: <113323@nixpkgs.nixlore.dev>
References: <113323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113323/commits/f83d4f86d500ab28c5e40edbb7ad56b3f8405cbd
X-GitHub-Login: witchof0x20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 23ebbdb7f71b..de1c67235f49 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -602,6 +602,7 @@ in {
           "^~ /.well-known" = {
             priority = 210;
             extraConfig = ''
+              absolute_redirect off;
               location = /.well-known/carddav {
                 return 301 /remote.php/dav;
               }
