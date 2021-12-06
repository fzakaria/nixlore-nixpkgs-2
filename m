From: "Wout Mertens" <Wout.Mertens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update nixos/modules/services/misc/osticket/default.nix
Date: Mon, 06 Dec 2021 10:07:51 +0000
Message-ID: <148959.patch.770ab1763c76@nixpkgs.nixlore.dev>
In-Reply-To: <148959@nixpkgs.nixlore.dev>
References: <148959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148959/commits/770ab1763c76fe5c0ffc7e542668e05839fd43bb
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aaron Andersen <aaron@fosslib.net>
---
 nixos/modules/services/misc/osticket/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/osticket/default.nix b/nixos/modules/services/misc/osticket/default.nix
index 2558b57ac00e..c8fac7f2bfd2 100644
--- a/nixos/modules/services/misc/osticket/default.nix
+++ b/nixos/modules/services/misc/osticket/default.nix
@@ -200,7 +200,7 @@ in
       # That way, tickets would be seen immediately
       systemd.services."${user}-cron" = mkIf cfg.enablePolling {
         description = "osTicket email polling";
-        script = "${pkg}/bin/osticket_cron";
+        serviceConfig.ExecStart = "${myPhp}/bin/php ${pkg}/api/cron.php";
         # We run this every minute but osTicket has its own timers
         startAt = "*:0/1";
         serviceConfig = {
