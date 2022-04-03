From: "Nico Stuhlmueller" <n+git@ncxst.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/{jitsi-meet,prosody}: Reload prosody after switch
Date: Sun, 03 Apr 2022 08:58:22 +0000
Message-ID: <167013.patch.47188071d22a@nixpkgs.nixlore.dev>
In-Reply-To: <167013@nixpkgs.nixlore.dev>
References: <167013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167013/commits/47188071d22aa49aea03ba3ee6a0c57cf9fa5eb5
X-GitHub-Login: ThePurox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jitsi breaks after switch, not allowing a second person to join a meeting.
This should fix the poblem.
See Issue:
https://github.com/NixOS/nixpkgs/issues/117212
---
 nixos/modules/services/web-apps/jitsi-meet.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
index be0b5b94fb26..b86690a024e6 100644
--- a/nixos/modules/services/web-apps/jitsi-meet.nix
+++ b/nixos/modules/services/web-apps/jitsi-meet.nix
@@ -257,6 +257,7 @@ in
       EnvironmentFile = [ "/var/lib/jitsi-meet/secrets-env" ];
       SupplementaryGroups = [ "jitsi-meet" ];
     };
+    systemd.services.prosody.reloadIfChanged = mkIf cfg.prosody.enable true;
 
     users.groups.jitsi-meet = {};
     systemd.tmpfiles.rules = [
