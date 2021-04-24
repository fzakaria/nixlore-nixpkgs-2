From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] modules/chatwoot: init
Date: Sat, 24 Apr 2021 21:26:43 +0000
Message-ID: <120566.patch.a40e3bb0612c@nixpkgs.nixlore.dev>
In-Reply-To: <120566@nixpkgs.nixlore.dev>
References: <120566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120566/commits/a40e3bb0612ca4ec8a2f74c299afad0f477bcd4b
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix            |   1 +
 nixos/modules/services/misc/chatwoot.nix | 156 +++++++++++++++++++++++
 2 files changed, 157 insertions(+)
 create mode 100644 nixos/modules/services/misc/chatwoot.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1f826220a0f3..1851be988cb2 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -504,6 +504,7 @@
   ./services/misc/canto-daemon.nix
   ./services/misc/calibre-server.nix
   ./services/misc/cfdyndns.nix
+  ./services/misc/chatwoot.nix
   ./services/misc/clipmenu.nix
   ./services/misc/clipcat.nix
   ./services/misc/cpuminer-cryptonight.nix
diff --git a/nixos/modules/services/misc/chatwoot.nix b/nixos/modules/services/misc/chatwoot.nix
new file mode 100644
index 000000000000..bb9d9d281f73
--- /dev/null
+++ b/nixos/modules/services/misc/chatwoot.nix
@@ -0,0 +1,156 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.chatwoot;
+  serviceBase = {
+    enable = true;
+
+    requires = ["network.target" "postgresql.service" "redis.service"];
+    # wants = ["postgres.service"];
+    partOf = ["chatwoot.target"];
+
+    path = pkgs.chatwoot.passthru.extraPath;
+
+    environment = {
+      PORT = toString cfg.port;
+      RAILS_ENV = "production";
+      NODE_ENV = "production";
+      RAILS_LOG_TO_STDOUT = "true";
+      FRONTEND_URL = cfg.externalUrl;
+      HOME = "/run/chatwoot";
+
+      POSTGRES_DATABASE = "chatwoot";
+      POSTGRES_USERNAME = "chatwoot";
+      POSTGRES_HOST = "";
+
+      REDIS_URL = "redis://localhost:6379";
+    } // cfg.extraConfig;
+
+    serviceConfig = {
+      Type = "simple";
+      DynamicUser = true;
+      User = "chatwoot";
+
+      RuntimeDirectory = "chatwoot";
+      RuntimeDirectoryMode = 0775;
+      WorkingDirectory = pkgs.chatwoot;
+      LogDirectory = "chatwoot";
+      StateDirectory = "chatwoot";
+
+      Restart = "always";
+      RestartSec = 1;
+      TimeoutStopSec = 30;
+      KillMode = "mixed";
+      StandartInput = null;
+      SyslogIdentifier = "%p";
+    };
+  };
+in
+{
+  options.services.chatwoot = {
+    enable = mkEnableOption "chatwoot";
+
+    externalUrl = mkOption {
+      type = types.str;
+      description = "URL over which chatwoot will be accessed";
+      default = "https://${cfg.domain}";
+    };
+
+    domain = mkOption {
+      type = types.str;
+      description = "Domain under which to run chatwoot";
+    };
+
+    port = mkOption {
+      description = "Port to listen at";
+      type = types.port;
+      default = 3000;
+    };
+
+    openFirewall = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Open ports in the firewall for chatwoot.";
+    };
+
+    extraConfig = mkOption {
+      type = types.attrs;
+      description = ''
+        Extra config options
+
+        See https://github.com/chatwoot/chatwoot/blob/develop/.env.example
+
+        Example
+        <literal>{
+          ENABLE_ACCOUNT_SIGNUP = true;
+          MAILER_SENDER_EMAIL = "YourCompany &lt;no-reply@company.tld&gt;";
+        }</literal>
+        '';
+      default = {};
+    };
+
+    nginx = mkEnableOption "chatwoot nginx configuration";
+  };
+
+  config = mkIf (cfg.enable) {
+    services.chatwoot.domain = mkDefault "https://${cfg.domain}";
+
+    networking.firewall = mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.port ];
+    };
+
+    services.redis = {
+      enable = true;
+    };
+
+    services.postgresql = {
+      enable = true;
+      ensureUsers = [{
+        name = "chatwoot";
+        ensurePermissions = { "DATABASE chatwoot" = "ALL PRIVILEGES"; };
+      }];
+      ensureDatabases = [ "chatwoot" ];
+    };
+
+    services.nginx = mkIf (cfg.nginx) {
+      enable = true;
+
+      recommendedTlsSettings = true;
+      recommendedOptimisation = true;
+      recommendedGzipSettings = true;
+      recommendedProxySettings = true;
+
+      virtualHosts.${cfg.domain} = {
+        enableACME = true;
+
+        locations."/" = {
+          proxyPass = "http://localhost:${toString cfg.port}";
+          proxyWebsockets = true;
+        };
+      };
+    };
+
+    systemd.targets.chatwoot = {
+      enable = true;
+      wants = ["chatwoot-web.service" "chatwoot-worker.service"];
+      wantedBy = ["multi-user.target"];
+    };
+
+    systemd.services.chatwoot-worker = serviceBase // {
+      enable = true;
+      serviceConfig = serviceBase.serviceConfig // {
+        ExecStart = "${pkgs.chatwoot.rubyEnv}/bin/bundle exec sidekiq -r ${pkgs.chatwoot} -C ${pkgs.chatwoot}/config/sidekiq.yml";
+      };
+    };
+
+    systemd.services.chatwoot-web = serviceBase // {
+      enable = true;
+      serviceConfig = serviceBase.serviceConfig // {
+        ExecStart = "${pkgs.chatwoot.rubyEnv}/bin/rails server -p \"$PORT\" -e \"$RAILS_ENV\"";
+        ExecStartPost = "${pkgs.coreutils}/bin/timeout 120 /bin/sh -c 'while ! ${pkgs.curl}/bin/curl \"localhost:${toString cfg.port}\" >/dev/null 2>/dev/null; do sleep 1s; done'";
+      };
+    };
+  };
+}
