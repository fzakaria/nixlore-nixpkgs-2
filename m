From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/nextcloud-notify_push: add some restart config to the service
Date: Fri, 18 Nov 2022 15:38:38 +0000
Message-ID: <201780.patch.6c24a28ea63a@nixpkgs.nixlore.dev>
In-Reply-To: <201780@nixpkgs.nixlore.dev>
References: <201780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201780/commits/6c24a28ea63a277e8c040bd2c2611067351f1279
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud-notify_push.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/web-apps/nextcloud-notify_push.nix b/nixos/modules/services/web-apps/nextcloud-notify_push.nix
index e86f21207a73..ccfea499c188 100644
--- a/nixos/modules/services/web-apps/nextcloud-notify_push.nix
+++ b/nixos/modules/services/web-apps/nextcloud-notify_push.nix
@@ -84,6 +84,8 @@ in
         User = "nextcloud";
         Group = "nextcloud";
         RuntimeDirectory = [ "nextcloud-notify_push" ];
+        Restart = "on-failure";
+        RestartSec = "5s";
       };
     };
 
