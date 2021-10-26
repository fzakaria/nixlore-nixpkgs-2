From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lemmy: systemd postgresql setup service cleanup
Date: Tue, 26 Oct 2021 10:13:03 +0000
Message-ID: <142939.patch.03ccc087833b@nixpkgs.nixlore.dev>
In-Reply-To: <142939@nixpkgs.nixlore.dev>
References: <142939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142939/commits/03ccc087833b30c9d4eb6d6ef419a9663525829b
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/lemmy.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
index ae7d0d02c894..7cd2357c4556 100644
--- a/nixos/modules/services/web-apps/lemmy.nix
+++ b/nixos/modules/services/web-apps/lemmy.nix
@@ -214,8 +214,6 @@ in
       systemd.services.lemmy-postgresql = mkIf cfg.settings.database.createLocally {
         description = "Lemmy postgresql db";
         after = [ "postgresql.service" ];
-        bindsTo = [ "postgresql.service" ];
-        requiredBy = [ "lemmy.service" ];
         partOf = [ "lemmy.service" ];
         script = with cfg.settings.database; ''
           PSQL() {
