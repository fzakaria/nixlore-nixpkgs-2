From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] meilisearch: nixpkgs-fmt
Date: Wed, 08 Sep 2021 07:40:51 +0000
Message-ID: <137078.patch.27dd4cf1c9db@nixpkgs.nixlore.dev>
In-Reply-To: <137078@nixpkgs.nixlore.dev>
References: <137078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137078/commits/27dd4cf1c9db8b77828575bf0099f169ba7a46af
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/search/meilisearch.nix | 25 +++++++++++--------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/search/meilisearch.nix b/nixos/modules/services/search/meilisearch.nix
index f8205fe550ad..9245bf68935a 100644
--- a/nixos/modules/services/search/meilisearch.nix
+++ b/nixos/modules/services/search/meilisearch.nix
@@ -5,7 +5,8 @@ with lib;
 let
   cfg = config.services.meilisearch;
 
-in {
+in
+{
 
   meta.maintainers = with maintainers; [ filalex77 ];
 
@@ -56,21 +57,23 @@ in {
   };
 
   ###### implementation
-  
+
   config = mkIf cfg.enable {
     systemd.services.meilisearch = {
       description = "MeiliSearch daemon";
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
-      environment = let
-        masterKey = mkIf (cfg.masterKeyFile != null) (builtins.readFile cfg.masterKeyFile);
-      in {
-        MEILI_DB_PATH = "/var/lib/meilisearch";
-        MEILI_HTTP_ADDR = "${cfg.listenAddress}:${toString cfg.listenPort}";
-        MEILI_MASTER_KEY = masterKey;
-        MEILI_NO_ANALYTICS = toString cfg.noAnalytics;
-        MEILI_ENV = cfg.environment;
-      };
+      environment =
+        let
+          masterKey = mkIf (cfg.masterKeyFile != null) (builtins.readFile cfg.masterKeyFile);
+        in
+        {
+          MEILI_DB_PATH = "/var/lib/meilisearch";
+          MEILI_HTTP_ADDR = "${cfg.listenAddress}:${toString cfg.listenPort}";
+          MEILI_MASTER_KEY = masterKey;
+          MEILI_NO_ANALYTICS = toString cfg.noAnalytics;
+          MEILI_ENV = cfg.environment;
+        };
       serviceConfig = {
         ExecStart = "${pkgs.meilisearch}/bin/meilisearch";
         DynamicUser = true;
