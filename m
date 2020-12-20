From: "Victor Nawothnig" <dminuoso+git@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Improve implementation
Date: Sun, 20 Dec 2020 23:50:32 +0000
Message-ID: <107296.patch.541fe5bf0cb5@nixpkgs.nixlore.dev>
In-Reply-To: <107296@nixpkgs.nixlore.dev>
References: <107296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107296/commits/541fe5bf0cb50df2572ee00249920eb3fa476286
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/unifi.nix | 61 +++++++++++++++++----
 1 file changed, 50 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/networking/unifi.nix b/nixos/modules/services/networking/unifi.nix
index e8489878c036..9a4c71a4da38 100644
--- a/nixos/modules/services/networking/unifi.nix
+++ b/nixos/modules/services/networking/unifi.nix
@@ -9,24 +9,46 @@ let
         ${optionalString (cfg.maximumJavaHeapSize != null) "-Xmx${(toString cfg.maximumJavaHeapSize)}m"} \
         -jar ${stateDir}/lib/ace.jar
   '';
+
+  sites = mapAttrsToList (siteId: site:
+    let gwCfg = if (site.configGatewayFile != null) then site.configGatewayFile
+                else pkgs.writeText "config.gateway.json" (builtins.toJSON site.configGateway);
+    in { name = siteId; path = gwCfg; }) cfg.sites;
+
+  siteOptions = { ... }: {
+    options = {
+        configGateway = mkOption {
+            type = with types; nullOr attrs;
+            default = null;
+            description = ''
+                The gateway configuration as per https://help.ui.com/hc/en-us/articles/215458888-UniFi-USG-Advanced-Configuration-Using-config-gateway-json.
+            '';
+            example = ''
+               { config.services.unifi.sites.default.configGateway = { system.conntrack.timeout.tcp.close = "20"; }; }
+            '';
+        };
+        configGatewayFile = mkOption {
+            type = with types; nullOr path;
+            default = null;
+            description = ''
+                The gateway configuration as per https://help.ui.com/hc/en-us/articles/215458888-UniFi-USG-Advanced-Configuration-Using-config-gateway-json as nix path to a JSON file.
+            '';
+        };
+    };
+  };
 in
 {
 
   options = {
     services.unifi.sites = mkOption {
-      description = "Site configuration";
+      description = ''
+        Site configuration
+
+        Warning: If this option is set, any existing config.gateway.json is replaced by what is declared here.
+      '';
       default = {};
       example = { default = { system.conntrack.timeout.tcp.close = "20"; }; };
-      type = with types; attrsOf (submodule {
-        options = {
-          configGateway = mkOption {
-            type = types.either types.str types.attrs;
-            description = ''
-              The gateway configuration as per https://help.ui.com/hc/en-us/articles/215458888-UniFi-USG-Advanced-Configuration-Using-config-gateway-json.
-            '';
-          };
-        };
-      });
+      type = with types; attrsOf (submodule siteOptions);
     };
 
     services.unifi.enable = mkOption {
@@ -126,6 +148,23 @@ in
       ];
     };
 
+    systemd.services.unifi-gateways = mkIf (cfg.sites != null) {
+      description = "UniFi Gateway Config Helper";
+      wantedBy = [ "unifi.service" ];
+      restartTriggers = map (s: s.path) sites;
+      serviceConfig.User = "unifi";
+      serviceConfig.RemainAfterExit = true;
+      serviceConfig.Type = "oneshot";
+      script = concatMapStringsSep "\n" (e:
+        let dir = "${stateDir}/sites/${e.name}";
+            file = "${dir}/config.gateway.json";
+        in ''
+            mkdir -p ${dir}
+            ln -fs ${e.path} ${file}
+        ''
+      ) sites;
+    };
+
     systemd.services.unifi = {
       description = "UniFi controller daemon";
       wantedBy = [ "multi-user.target" ];
