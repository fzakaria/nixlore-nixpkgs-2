From: "Charles Hall" <charles@computer.surgery>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/lemmy: reduce moving parts
Date: Thu, 15 Jun 2023 10:57:39 +0000
Message-ID: <237907.patch.d5f75c2eb52b@nixpkgs.nixlore.dev>
In-Reply-To: <237907@nixpkgs.nixlore.dev>
References: <237907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237907/commits/d5f75c2eb52b8563eb8c1cd1d35823486407e3f8
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a3527512d7a9fbad6a20aab6eacfcae101028757)
---
 nixos/modules/services/web-apps/lemmy.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
index fce9b0b7ae5a..af921bae6597 100644
--- a/nixos/modules/services/web-apps/lemmy.nix
+++ b/nixos/modules/services/web-apps/lemmy.nix
@@ -167,7 +167,7 @@ in
         description = "Lemmy server";
 
         environment = {
-          LEMMY_CONFIG_LOCATION = "/run/lemmy/config.hjson";
+          LEMMY_CONFIG_LOCATION = "${settingsFormat.generate "config.hjson" cfg.settings}";
           LEMMY_DATABASE_URL = mkIf (cfg.database.uri != null) cfg.database.uri;
         };
 
@@ -185,7 +185,6 @@ in
         serviceConfig = {
           DynamicUser = true;
           RuntimeDirectory = "lemmy";
-          ExecStartPre = "${pkgs.coreutils}/bin/install -m 600 ${settingsFormat.generate "config.hjson" cfg.settings} /run/lemmy/config.hjson";
           ExecStart = "${cfg.server.package}/bin/lemmy_server";
         };
       };
