From: "Nico Stuhlmueller" <n+git@ncxst.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/{jitsi-meet,prosody}: Reload prosody after switch
Date: Wed, 24 Aug 2022 08:24:55 +0000
Message-ID: <188139.patch.e6d6f87da640@nixpkgs.nixlore.dev>
In-Reply-To: <188139@nixpkgs.nixlore.dev>
References: <188139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188139/commits/e6d6f87da6403846163a3f79128daedb7fe8b32e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jitsi breaks after switch, not allowing a second person to join a meeting.
This should fix the poblem.
See Issue:
https://github.com/NixOS/nixpkgs/issues/117212

(cherry picked from commit 47188071d22aa49aea03ba3ee6a0c57cf9fa5eb5)
---
 nixos/modules/services/web-apps/jitsi-meet.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
index 8ad92706b064..05142db6632b 100644
--- a/nixos/modules/services/web-apps/jitsi-meet.nix
+++ b/nixos/modules/services/web-apps/jitsi-meet.nix
@@ -268,6 +268,7 @@ in
         SupplementaryGroups = [ "jitsi-meet" ];
       };
     };
+    systemd.services.prosody.reloadIfChanged = mkIf cfg.prosody.enable true;
 
     users.groups.jitsi-meet = {};
     systemd.tmpfiles.rules = [
