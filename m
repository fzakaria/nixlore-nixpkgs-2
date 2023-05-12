From: "Anish Lakhwara" <anish+github@lakhwara.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update nixos/modules/services/web-apps/freshrss.nix
Date: Fri, 12 May 2023 10:45:54 +0000
Message-ID: <231447.patch.cb0cb50d4bdc@nixpkgs.nixlore.dev>
In-Reply-To: <231447@nixpkgs.nixlore.dev>
References: <231447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231447/commits/cb0cb50d4bdc05d894d3905e244d9e34e05f0e0f
X-GitHub-Login: Chickensoupwithrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jian Lin <75130626+jian-lin@users.noreply.github.com>
---
 nixos/modules/services/web-apps/freshrss.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/freshrss.nix b/nixos/modules/services/web-apps/freshrss.nix
index cde46633312b..3fde2c1d8e56 100644
--- a/nixos/modules/services/web-apps/freshrss.nix
+++ b/nixos/modules/services/web-apps/freshrss.nix
@@ -278,7 +278,7 @@ in
       systemd.services.freshrss-updater = {
         description = "FreshRSS feed updater";
         wants = [ "network-online.target" ];
-        bindsTo = [ ] ++ optional usePostgresql "postgresql.service" ++ optional useMysql "mysql.service";
+        bindsTo = optional usePostgresql "postgresql.service" ++ optional useMysql "mysql.service";
         after = [ "freshrss-config.service" ];
         wantedBy = [ "multi-user.target" ];
         startAt = "*:0/5";
