From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/grafana-agent: replace `settings.prometheus` with `settings.metrics`
Date: Sun, 19 Jun 2022 09:55:12 +0000
Message-ID: <178224.patch.2cca676e6962@nixpkgs.nixlore.dev>
In-Reply-To: <178224@nixpkgs.nixlore.dev>
References: <178224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178224/commits/2cca676e6962cb3618c91ba4103b6a03ff66d9e8
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://github.com/grafana/agent/pull/1540, -prometheus.*
flages were deprecated in 0.19.0 in favor of the -metrics.*
counterparts. Same applies to `loki` being renamed to `logs`.

I'm not sure if the config file format is still supported (it could be),
but we shouldn't use deprecated configs.
---
 nixos/modules/services/monitoring/grafana-agent.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/monitoring/grafana-agent.nix b/nixos/modules/services/monitoring/grafana-agent.nix
index 021ddaa8ee0d..c8d45c37b4d2 100644
--- a/nixos/modules/services/monitoring/grafana-agent.nix
+++ b/nixos/modules/services/monitoring/grafana-agent.nix
@@ -56,7 +56,7 @@ in
           # Don't bind on the default port 80
           http_listen_port = 9090;
         };
-        prometheus = {
+        metrics = {
           wal_directory = "\${STATE_DIRECTORY}";
           global.scrape_interval = "5s";
         };
@@ -69,7 +69,7 @@ in
       };
 
       example = {
-        loki.configs = [{
+        logs.configs = [{
           name = "default";
           scrape_configs = [
             {
