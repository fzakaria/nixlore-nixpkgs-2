From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/journalbeat: Add a loose dependency on elasticsearch
Date: Wed, 15 Dec 2021 19:13:31 +0000
Message-ID: <150879.patch.8526f30f021f@nixpkgs.nixlore.dev>
In-Reply-To: <150879@nixpkgs.nixlore.dev>
References: <150879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150879/commits/8526f30f021fc6a505b4dd2084b582f449730113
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
