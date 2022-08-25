From: "CrystalGamma" <dev@crystalgamma.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/jitsi-meet: fix property conflict
Date: Thu, 25 Aug 2022 11:07:58 +0000
Message-ID: <188281.patch.13ddeae097d8@nixpkgs.nixlore.dev>
In-Reply-To: <188281@nixpkgs.nixlore.dev>
References: <188281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188281/commits/13ddeae097d8f1c808d28658c31c758399590037
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#167013 introduced a property conflict with the concurrently-written commit
aea940da63c27f503915a5ca44cbb9eddf2674f6, over property
systemd.services.prosody. Fix this by moving the reload option into the block.

(cherry picked from commit f02151af242aa68dd1749b3946c646dc0294c4d9)
---
 nixos/modules/services/web-apps/jitsi-meet.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
index 05142db6632b..7db817c7fce4 100644
--- a/nixos/modules/services/web-apps/jitsi-meet.nix
+++ b/nixos/modules/services/web-apps/jitsi-meet.nix
@@ -267,8 +267,8 @@ in
         EnvironmentFile = [ "/var/lib/jitsi-meet/secrets-env" ];
         SupplementaryGroups = [ "jitsi-meet" ];
       };
+      reloadIfChanged = true;
     };
-    systemd.services.prosody.reloadIfChanged = mkIf cfg.prosody.enable true;
 
     users.groups.jitsi-meet = {};
     systemd.tmpfiles.rules = [
