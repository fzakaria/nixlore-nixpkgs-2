From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <kpg@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] nixos/fossil-server: don't create directories automatically
Date: Sat, 31 Oct 2020 11:39:00 +0000
Message-ID: <102221.patch.9d3745023d7a@nixpkgs.nixlore.dev>
In-Reply-To: <102221@nixpkgs.nixlore.dev>
References: <102221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102221/commits/9d3745023d7ac36e601843336173e9f122787330
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

User should manually create his Fossil repositories, then point the
Fossil server to them.
---
 nixos/modules/services/development/fossil-server.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/nixos/modules/services/development/fossil-server.nix b/nixos/modules/services/development/fossil-server.nix
index d40a166284c2..e9ea901ff460 100644
--- a/nixos/modules/services/development/fossil-server.nix
+++ b/nixos/modules/services/development/fossil-server.nix
@@ -111,13 +111,6 @@ in
 
     networking.firewall.allowedTCPPorts = [ cfg.port ];
     systemd.services.fossil = {
-      preStart = if lib.strings.hasSuffix ".fossil" cfg.repository
-                 then ""
-                 else  ''
-                   if [ ! -d ${cfg.repository} ]; then
-                     mkdir -pv ${cfg.repository};
-                   fi
-                 '';
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
