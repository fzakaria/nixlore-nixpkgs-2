From: "chayleaf" <chayleaf-git@pavluk.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-exporter-nextcloud: fix passwordFile option
Date: Wed, 13 Sep 2023 16:44:26 +0000
Message-ID: <254984.patch.b19d40374804@nixpkgs.nixlore.dev>
In-Reply-To: <254984@nixpkgs.nixlore.dev>
References: <254984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254984/commits/b19d403748049979ab8eb5c798a170ed992e04fe
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"" isn't a valid value for an option of type `path`, so by default the
module threw an error after the last commit. This makes it be a nullable
option instead, so password files can still be used.
---
 .../services/monitoring/prometheus/exporters/nextcloud.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/nextcloud.nix b/nixos/modules/services/monitoring/prometheus/exporters/nextcloud.nix
index 28add020f5cc..231f9a81b6c8 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/nextcloud.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/nextcloud.nix
@@ -34,9 +34,9 @@ in
       '';
     };
     tokenFile = mkOption {
-      type = types.path;
+      type = with types; nullOr path;
       example = "/path/to/token-file";
-      default = "";
+      default = null;
       description = lib.mdDoc ''
         File containing the token for connecting to Nextcloud.
         Make sure that this file is readable by the exporter user.
@@ -58,7 +58,7 @@ in
           --addr ${cfg.listenAddress}:${toString cfg.port} \
           --timeout ${cfg.timeout} \
           --server ${cfg.url} \
-          ${if cfg.tokenFile == "" then ''
+          ${if cfg.tokenFile == null then ''
             --username ${cfg.username} \
             --password ${escapeShellArg "@${cfg.passwordFile}"} \
          '' else ''
