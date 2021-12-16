From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] nixos/journalbeat: Add a loose dependency on elasticsearch
Date: Thu, 16 Dec 2021 15:36:43 +0000
Message-ID: <150979.patch.813afad3048a@nixpkgs.nixlore.dev>
In-Reply-To: <150979@nixpkgs.nixlore.dev>
References: <150979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150979/commits/813afad3048a31fb3ad2a54a25f1b2679eb4ba59
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoid unnecssary back-off when elasticsearch is running on the same
host.
---
 nixos/modules/services/logging/journalbeat.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/logging/journalbeat.nix b/nixos/modules/services/logging/journalbeat.nix
index b34fb308f586..48b02142cb4c 100644
--- a/nixos/modules/services/logging/journalbeat.nix
+++ b/nixos/modules/services/logging/journalbeat.nix
@@ -88,6 +88,8 @@ in
     systemd.services.journalbeat = {
       description = "Journalbeat log shipper";
       wantedBy = [ "multi-user.target" ];
+      wants = [ "elasticsearch.service" ];
+      after = [ "elasticsearch.service" ];
       preStart = ''
         mkdir -p ${cfg.stateDir}/data
         mkdir -p ${cfg.stateDir}/logs
