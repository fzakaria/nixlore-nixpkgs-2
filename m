From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/transmission: add dhtBootstrapNodes option
Date: Tue, 01 Nov 2022 17:35:39 +0000
Message-ID: <199016.patch.7c6139f5904f@nixpkgs.nixlore.dev>
In-Reply-To: <199016@nixpkgs.nixlore.dev>
References: <199016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199016/commits/7c6139f5904faec32f553505f3a9073c61e8fc60
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/torrent/transmission.nix | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
index 5e0d13211bcf..3c3a9b5f2fc9 100644
--- a/nixos/modules/services/torrent/transmission.nix
+++ b/nixos/modules/services/torrent/transmission.nix
@@ -14,6 +14,9 @@ let
   watchDir = "watchdir";
   settingsFormat = pkgs.formats.json {};
   settingsFile = settingsFormat.generate "settings.json" cfg.settings;
+  bootstrapFile = builtins.toFile "dht.bootstrap" (lib.concatMapStrings
+    (node: "${node.host} ${toString node.port}\n")
+    cfg.dhtBootstrapNodes);
 in
 {
   imports = [
@@ -249,6 +252,29 @@ in
           For instance, SSH sessions may time out more easily.
         '';
       };
+
+      dhtBootstrapNodes = mkOption {
+        type = with types;
+          listOf (submodule {
+            options = {
+              host = mkOption { type = str; description = "Hostname or IP address."; };
+              port = mkOption { type = port; description = "Port number."; };
+            };
+          });
+        default = [ ];
+        description = "List of nodes from which to bootstap into the DHT.";
+        example = literalExpression ''
+          [
+            { host = "dht.transmissionbt.com";
+              port = 6881;
+            }
+            { host = config.services.magnetico.crawler.address;
+              port = config.services.magnetico.crawler.port;
+            }
+          ]
+        '';
+      };
+
     };
   };
 
@@ -286,6 +312,9 @@ in
           ${pkgs.jq}/bin/jq --slurp add ${settingsFile} '${cfg.credentialsFile}' |
           install -D -m 600 -o '${cfg.user}' -g '${cfg.group}' /dev/stdin \
            '${cfg.home}/${settingsDir}/settings.json'
+          ${lib.optionalString (cfg.dhtBootstrapNodes != [ ]) ''
+            ln -sf ${bootstrapFile} ${cfg.home}/${settingsDir}
+          ''}
         '')];
         ExecStart="${pkgs.transmission}/bin/transmission-daemon -f -g ${cfg.home}/${settingsDir} ${escapeShellArgs cfg.extraFlags}";
         ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
