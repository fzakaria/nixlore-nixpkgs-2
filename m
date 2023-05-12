From: "Anish Lakhwara" <anish+github@lakhwara.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/freshrss: Wait after network and database
Date: Fri, 12 May 2023 10:45:53 +0000
Message-ID: <231447.patch.a7f8bef9720c@nixpkgs.nixlore.dev>
In-Reply-To: <231447@nixpkgs.nixlore.dev>
References: <231447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231447/commits/a7f8bef9720c1b4464dd07641b0fa69f828ffe42
X-GitHub-Login: Chickensoupwithrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/freshrss.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/freshrss.nix b/nixos/modules/services/web-apps/freshrss.nix
index 89e29f7ccb51..cde46633312b 100644
--- a/nixos/modules/services/web-apps/freshrss.nix
+++ b/nixos/modules/services/web-apps/freshrss.nix
@@ -3,7 +3,8 @@
 with lib;
 let
   cfg = config.services.freshrss;
-
+  usePostgresql = cfg.database.type == "pgsql";
+  useMysql = cfg.database.type == "mysql";
   poolName = "freshrss";
 in
 {
@@ -243,6 +244,9 @@ in
         in
         {
           description = "Set up the state directory for FreshRSS before use";
+          wants = [ "network-online.target" ];
+          after = [ "network-online.target" ];
+          bindsTo = [ ] ++ optional usePostgresql "postgresql.service" ++ optional useMysql "mysql.service";
           wantedBy = [ "multi-user.target" ];
           serviceConfig = defaultServiceConfig //{
             Type = "oneshot";
@@ -273,6 +277,8 @@ in
 
       systemd.services.freshrss-updater = {
         description = "FreshRSS feed updater";
+        wants = [ "network-online.target" ];
+        bindsTo = [ ] ++ optional usePostgresql "postgresql.service" ++ optional useMysql "mysql.service";
         after = [ "freshrss-config.service" ];
         wantedBy = [ "multi-user.target" ];
         startAt = "*:0/5";
