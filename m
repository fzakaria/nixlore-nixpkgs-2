From: "CrystalGamma" <dev@crystalgamma.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/jitsi-meet: fix property conflict
Date: Wed, 24 Aug 2022 08:42:48 +0000
Message-ID: <188141.patch.931044423c44@nixpkgs.nixlore.dev>
In-Reply-To: <188141@nixpkgs.nixlore.dev>
References: <188141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188141/commits/931044423c44bfc9577c6c0f60f1e0e0435288af
X-GitHub-Login: CrystalGamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#167013 introduced a property conflict with the concurrently-written commit
aea940da63c27f503915a5ca44cbb9eddf2674f6, over property
systemd.services.prosody. Fix this by moving the reload option into the block.
---
 nixos/modules/services/web-apps/jitsi-meet.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
index a50ba0226154..ecc00c7899bd 100644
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
