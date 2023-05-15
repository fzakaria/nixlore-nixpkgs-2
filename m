From: "harvidsen" <hakon.arvidsen@eviny.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Add redpanda console service
Date: Mon, 15 May 2023 13:15:30 +0000
Message-ID: <232042.patch.db530f34be9b@nixpkgs.nixlore.dev>
In-Reply-To: <232042@nixpkgs.nixlore.dev>
References: <232042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232042/commits/db530f34be9bc1936803feb7bb12fe1a6c48938d
X-GitHub-Login: harvidsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix                    |  1 +
 nixos/modules/module-list.nix                 |  1 +
 .../services/misc/redpanda-console.nix        | 91 +++++++++++++++++++
 3 files changed, 93 insertions(+)
 create mode 100644 nixos/modules/services/misc/redpanda-console.nix

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 8ba339ffcb69..9ac4db74c81b 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -667,6 +667,7 @@ in
       localtimed = 325;
       automatic-timezoned = 326;
       # redpanda = 327; # TODO: Do we need this?
+      # redpanda-console = 328; # TODO: Do we need this?
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 321d8efd25b7..5493591f9175 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -686,6 +686,7 @@
   ./services/misc/readarr.nix
   ./services/misc/redmine.nix
   ./services/misc/redpanda.nix
+  ./services/misc/redpanda-console.nix
   ./services/misc/ripple-data-api.nix
   ./services/misc/rippled.nix
   ./services/misc/rmfakecloud.nix
diff --git a/nixos/modules/services/misc/redpanda-console.nix b/nixos/modules/services/misc/redpanda-console.nix
new file mode 100644
index 000000000000..e724f4208ec1
--- /dev/null
+++ b/nixos/modules/services/misc/redpanda-console.nix
@@ -0,0 +1,91 @@
+{ config, lib, pkgs, ... }:
+with lib;
+
+let
+  inherit (builtins) toJSON toFile;
+  inherit (lib.attrsets) recursiveUpdate;
+  inherit (pkgs) redpanda-console;
+
+  cfg = config.services.redpanda-console;
+  brokers = concatStringsSep ","
+    (map (x: x.address + ":" + toString x.port) cfg.kafkaBrokers);
+
+  defaultConfig = {
+    kafka.brokers = brokers;
+    server.listenPort = cfg.port;
+  };
+
+  consoleConfig = recursiveUpdate defaultConfig cfg.settings;
+  consoleYaml = toFile "redpanda-console.yaml" ( toJSON consoleConfig );
+
+in
+{
+  options.services.redpanda-console = with types; {
+    enable = mkOption {
+      type = bool;
+      default = false;
+      description = "Enable Redpanda console";
+    };
+
+    kafkaBrokers = mkOption {
+      description = "Kafka brokers to connect to";
+      default = [ ];
+      type = listOf (submodule {
+        options = {
+          address = mkOption {
+            type = str;
+          };
+          port = mkOption {
+            type = port;
+          };
+        };
+      });
+    };
+
+    port = mkOption {
+      type = port;
+      default = 8080;
+      description = "Port to listen on";
+    };
+
+    openPorts = mkOption {
+      type = bool;
+      default = true;
+      description = "Open port in firewall";
+    };
+
+    settings = mkOption {
+      type = attrsOf anything;
+      default = { };
+      description = ''Redpanda console configuration properties
+
+      Reference: https://docs.redpanda.com/docs/reference/console/config/
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = consoleConfig.kafka.brokers != "";
+        message = "No Kafka brokers specified";
+      }
+    ];
+
+    networking.firewall.allowedTCPPorts = mkIf cfg.openPorts [ cfg.port ];
+
+    systemd.services.redpanda-console = {
+      description = "Redpanda Console, UI for Kafka/Redpanda.";
+      wantedBy = [ "multi-user.target" ];
+      wants = [ "network-online.target" ];
+      after = [ "network-online.target" ];
+      documentation = [ "https://docs.redpanda.com" ];
+      serviceConfig = {
+        ExecStart = "${redpandaconsole}/bin/redpanda-console -config.filepath ${consoleYaml}";
+        Restart="on-failure";
+        TimeoutStartSec = 120;
+        RestartSec = 5;
+      };
+    };
+  };
+}
