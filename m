From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] nixos/nebula: replace extraConfig option with a settings option
Date: Mon, 01 Feb 2021 02:49:10 +0000
Message-ID: <111518.patch.e8eaea9627ce@nixpkgs.nixlore.dev>
In-Reply-To: <111518@nixpkgs.nixlore.dev>
References: <111518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111518/commits/e8eaea9627ce92ae35b0696154f68e00cd14fa7a
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nebula.nix | 61 +++++++++++++-------
 1 file changed, 39 insertions(+), 22 deletions(-)

diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
index 84eda281c854..888f9f96fbe6 100644
--- a/nixos/modules/services/networking/nebula.nix
+++ b/nixos/modules/services/networking/nebula.nix
@@ -7,6 +7,9 @@ let
   cfg = config.services.nebula;
   nebulaDesc = "Nebula VPN service";
 
+  format = pkgs.formats.yaml {};
+  configFile = format.generate "nebula-config.yml" cfg.settings;
+
 in
 {
   # Interface
@@ -115,10 +118,14 @@ in
       example = ''[ { port = "any"; proto = "any"; host = "any"; } ]'';
     };
 
-    extraConfig = mkOption {
-      type = types.attrs;
+    settings = {
+      type = format.type;
       default = {};
-      description = "Extra configuration added to the Nebula config file.";
+      description = ''
+        Nebula configuration. Refer to
+        <link xlink:href="https://github.com/slackhq/nebula/blob/master/examples/config.yml"/>
+        for details on supported values.
+      '';
       example = literalExample ''
         {
           lighthouse.dns = {
@@ -134,28 +141,38 @@ in
 
   config =
     let
-      # Convert the options to an attrset.
-      optionConfigSet = {
-        pki = { ca = cfg.ca; cert = cfg.cert; key = cfg.key; };
-        static_host_map = cfg.staticHostMap;
-        lighthouse = { am_lighthouse = cfg.isLighthouse; hosts = cfg.lighthouses; };
-        listen = { host = cfg.listen.host; port = cfg.listen.port; };
-        punchy = { punch = cfg.punch; };
-        tun = { disabled = cfg.tun.disable; dev = cfg.tun.device; };
-        firewall = { inbound = cfg.firewall.inbound; outbound = cfg.firewall.outbound; };
-      };
-
-      # Merge in the extraconfig attrset.
-      mergedConfigSet = lib.recursiveUpdate optionConfigSet cfg.extraConfig;
-
-      # Dump the config to JSON. Because Nebula reads YAML and YAML is a superset of JSON, this works.
-      nebulaConfig = pkgs.writeTextFile { name = "nebula-config.yml"; text = (builtins.toJSON mergedConfigSet); };
-
       # The service needs to launch as root to access the tun device, if it's enabled.
       serviceUser = if cfg.tun.disable then "nebula" else "root";
       serviceGroup = if cfg.tun.disable then "nebula" else "root";
-
     in mkIf cfg.enable {
+      services.nebula.settings = {
+        pki = {
+          ca = cfg.ca;
+          cert = cfg.cert;
+          key = cfg.key;
+        };
+        static_host_map = cfg.staticHostMap;
+        lighthouse = {
+          am_lighthouse = cfg.isLighthouse;
+          hosts = cfg.lighthouses;
+        };
+        listen = {
+          host = cfg.listen.host;
+          port = cfg.listen.port;
+        };
+        punchy = {
+          punch = cfg.punch;
+        };
+        tun = {
+          disabled = cfg.tun.disable;
+          dev = cfg.tun.device;
+        };
+        firewall = {
+          inbound = cfg.firewall.inbound;
+          outbound = cfg.firewall.outbound;
+        };
+      };
+
       # Create systemd service for Nebula.
       systemd.services.nebula = {
         description = nebulaDesc;
@@ -167,7 +184,7 @@ in
           Restart = "always";
           User = serviceUser;
           Group = serviceGroup;
-          ExecStart = "${cfg.package}/bin/nebula -config ${nebulaConfig}";
+          ExecStart = "${cfg.package}/bin/nebula -config ${configFile}";
         };
       };
 
