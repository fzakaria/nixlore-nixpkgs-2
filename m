From: "illustris" <rharikrishnan95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/jitsi-meet: include jitsi prosody plugins in prosody extraPluginPaths
Date: Mon, 05 Jul 2021 18:31:39 +0000
Message-ID: <129357.patch.5fb0d67b42d7@nixpkgs.nixlore.dev>
In-Reply-To: <129357@nixpkgs.nixlore.dev>
References: <129357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129357/commits/5fb0d67b42d78ed01c2f3d64ae97bd8bf1c35c3a
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e0089c38ca2f9f2b9a46ffcf74a9908f53d51459)
---
 nixos/modules/services/web-apps/jitsi-meet.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
index a98dd1f91c6c..997604754e42 100644
--- a/nixos/modules/services/web-apps/jitsi-meet.nix
+++ b/nixos/modules/services/web-apps/jitsi-meet.nix
@@ -186,6 +186,7 @@ in
         }
       ];
       extraModules = [ "pubsub" ];
+      extraPluginPaths = [ "${pkgs.jitsi-meet-prosody}/share/prosody-plugins" ];
       extraConfig = mkAfter ''
         Component "focus.${cfg.hostName}" "client_proxy"
           target_address = "focus@auth.${cfg.hostName}"
