From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] f mod
Date: Sat, 24 Apr 2021 21:26:46 +0000
Message-ID: <120566.patch.03a206d5c00f@nixpkgs.nixlore.dev>
In-Reply-To: <120566@nixpkgs.nixlore.dev>
References: <120566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120566/commits/03a206d5c00ff8d8f1fca051365f49e01589c41e
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/chatwoot.nix | 88 ++++++++++++++++++------
 1 file changed, 67 insertions(+), 21 deletions(-)

diff --git a/nixos/modules/services/misc/chatwoot.nix b/nixos/modules/services/misc/chatwoot.nix
index bb9d9d281f73..ed3c7ed041ff 100644
--- a/nixos/modules/services/misc/chatwoot.nix
+++ b/nixos/modules/services/misc/chatwoot.nix
@@ -4,21 +4,32 @@ with lib;
 
 let
   cfg = config.services.chatwoot;
+
+  baseCfg = {
+    Type = "simple";
+    DynamicUser = true;
+    User = "chatwoot";
+
+    RuntimeDirectory = "chatwoot";
+    RuntimeDirectoryMode = 0775;
+    WorkingDirectory = pkgs.chatwoot;
+    LogsDirectory = "chatwoot";
+    StateDirectory = "chatwoot";
+  };
+
   serviceBase = {
     enable = true;
 
     requires = ["network.target" "postgresql.service" "redis.service"];
-    # wants = ["postgres.service"];
     partOf = ["chatwoot.target"];
 
-    path = pkgs.chatwoot.passthru.extraPath;
+    path = pkgs.chatwoot.passthru.extraPath ++ [ pkgs.chatwoot ];
 
     environment = {
       PORT = toString cfg.port;
       RAILS_ENV = "production";
       NODE_ENV = "production";
       RAILS_LOG_TO_STDOUT = "true";
-      FRONTEND_URL = cfg.externalUrl;
       HOME = "/run/chatwoot";
 
       POSTGRES_DATABASE = "chatwoot";
@@ -26,19 +37,9 @@ let
       POSTGRES_HOST = "";
 
       REDIS_URL = "redis://localhost:6379";
-    } // cfg.extraConfig;
-
-    serviceConfig = {
-      Type = "simple";
-      DynamicUser = true;
-      User = "chatwoot";
-
-      RuntimeDirectory = "chatwoot";
-      RuntimeDirectoryMode = 0775;
-      WorkingDirectory = pkgs.chatwoot;
-      LogDirectory = "chatwoot";
-      StateDirectory = "chatwoot";
+    } // cfg.settings;
 
+    serviceConfig = baseCfg // {
       Restart = "always";
       RestartSec = 1;
       TimeoutStopSec = 30;
@@ -75,12 +76,12 @@ in
       description = "Open ports in the firewall for chatwoot.";
     };
 
-    extraConfig = mkOption {
+    settings = mkOption {
       type = types.attrs;
       description = ''
-        Extra config options
+        Chatwoot settings
 
-        See https://github.com/chatwoot/chatwoot/blob/develop/.env.example
+        For documentation see https://github.com/chatwoot/chatwoot/blob/develop/.env.example
 
         Example
         <literal>{
@@ -95,7 +96,9 @@ in
   };
 
   config = mkIf (cfg.enable) {
-    services.chatwoot.domain = mkDefault "https://${cfg.domain}";
+    services.chatwoot.settings = {
+      FRONTEND_URL = cfg.externalUrl;
+    };
 
     networking.firewall = mkIf cfg.openFirewall {
       allowedTCPPorts = [ cfg.port ];
@@ -117,6 +120,8 @@ in
     services.nginx = mkIf (cfg.nginx) {
       enable = true;
 
+      # those get enabled by setup script aswell
+      # see https://github.com/chatwoot/chatwoot/blob/master/deployment/setup_20.04.sh
       recommendedTlsSettings = true;
       recommendedOptimisation = true;
       recommendedGzipSettings = true;
@@ -125,9 +130,22 @@ in
       virtualHosts.${cfg.domain} = {
         enableACME = true;
 
+        extraConfig = ''
+          underscores_in_headers on;
+        '';
+
         locations."/" = {
           proxyPass = "http://localhost:${toString cfg.port}";
           proxyWebsockets = true;
+
+          extraConfig = ''
+            proxy_pass_header Authorization;
+
+            proxy_buffering off;
+            client_max_body_size 0;
+            proxy_read_timeout 36000s;
+            proxy_redirect off;
+          '';
         };
       };
     };
@@ -138,17 +156,45 @@ in
       wantedBy = ["multi-user.target"];
     };
 
+    systemd.services.chatwoot-migrate = serviceBase // {
+      enable = true;
+
+      /* preStart = ''
+        /run/wrappers/bin/su postgres -s /bin/sh -c "psql -d chatwoot -c 'CREATE EXTENSION IF NOT EXISTS \"pgcrypto\";'"
+      ''; */
+
+      script = ''
+        FLAG="$STATE_DIRECTORY/has_been_initialized"
+        if [ ! -e "$FLAG" ]; then
+          export DISABLE_DATABASE_ENVIRONMENT_CHECK=1
+          ${pkgs.chatwoot.rubyEnv.wrappedRuby}/bin/bundle exec rake db:environment:set
+          ${pkgs.chatwoot.rubyEnv.wrappedRuby}/bin/bundle exec rake db:schema:load
+          touch "$FLAG"
+        else
+        ${pkgs.chatwoot.rubyEnv.wrappedRuby}/bin/bundle exec rake db:migrate
+        fi
+      '';
+
+      serviceConfig = baseCfg // {
+        # ExecStart = "${pkgs.chatwoot.rubyEnv.wrappedRuby}/bin/bundle exec rake db:migrate";
+        PermissionsStartOnly = true;
+        Type = "oneshot";
+      };
+    };
+
     systemd.services.chatwoot-worker = serviceBase // {
       enable = true;
+      requires = serviceBase.requires ++ [ "chatwoot-migrate.service" ];
       serviceConfig = serviceBase.serviceConfig // {
-        ExecStart = "${pkgs.chatwoot.rubyEnv}/bin/bundle exec sidekiq -r ${pkgs.chatwoot} -C ${pkgs.chatwoot}/config/sidekiq.yml";
+        ExecStart = "${pkgs.chatwoot.rubyEnv.wrappedRuby}/bin/bundle exec sidekiq -r ${pkgs.chatwoot} -C ${pkgs.chatwoot}/config/sidekiq.yml";
       };
     };
 
     systemd.services.chatwoot-web = serviceBase // {
       enable = true;
+      requires = serviceBase.requires ++ [ "chatwoot-migrate.service" ];
       serviceConfig = serviceBase.serviceConfig // {
-        ExecStart = "${pkgs.chatwoot.rubyEnv}/bin/rails server -p \"$PORT\" -e \"$RAILS_ENV\"";
+        ExecStart = "${pkgs.chatwoot.rubyEnv.wrappedRuby}/bin/bundle exec rails server -p \"$PORT\" -e \"$RAILS_ENV\"";
         ExecStartPost = "${pkgs.coreutils}/bin/timeout 120 /bin/sh -c 'while ! ${pkgs.curl}/bin/curl \"localhost:${toString cfg.port}\" >/dev/null 2>/dev/null; do sleep 1s; done'";
       };
     };
