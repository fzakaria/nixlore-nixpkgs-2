From: "Tom Dohrmann" <erbse.13@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/nebula: add DNS options
Date: Sat, 05 Aug 2023 08:13:05 +0000
Message-ID: <247300.patch.5151a6ffc3a3@nixpkgs.nixlore.dev>
In-Reply-To: <247300@nixpkgs.nixlore.dev>
References: <247300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247300/commits/5151a6ffc3a3aa1cb8aa970370632b9518284410
X-GitHub-Login: Freax13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch makes it possible to enable Nebula's DNS server.
The chosen port will be allowed in the firewall.
CAP_NET_BIND_SERVICE will be set when required.
---
 .../manual/release-notes/rl-2311.section.md   |  2 ++
 nixos/modules/services/networking/nebula.nix  | 36 +++++++++++++++----
 2 files changed, 32 insertions(+), 6 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index 4e8bd3642813..e4a029e97ecd 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -136,6 +136,8 @@
 
 - `buildGoModule` `go-modules` attrs have been renamed to `goModules`.
 
+- `services.nebula` has new options related to Nebula's DNS server.
+
 - The `fonts.fonts` and `fonts.enableDefaultFonts` options have been renamed to `fonts.packages` and `fonts.enableDefaultPackages` respectively.
 
 - `services.fail2ban.jails` can now be configured with attribute sets defining settings and filters instead of lines. The stringed options `daemonConfig` and `extraSettings` have respectively been replaced by `daemonSettings` and `jails.DEFAULT.settings` which use attribute sets.
diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
index e1a8c6740f57..d464a1aa895a 100644
--- a/nixos/modules/services/networking/nebula.nix
+++ b/nixos/modules/services/networking/nebula.nix
@@ -133,6 +133,24 @@ in
               example = [ { port = "any"; proto = "any"; host = "any"; } ];
             };
 
+            serveDns = mkOption {
+              type = types.bool;
+              default = false;
+              description = lib.mdDoc "Enable or disable the DNS listener. Can only be enabled on lighthouse nodes.";
+            };
+
+            dns.host = mkOption {
+              type = types.nullOr types.str;
+              default = null;
+              description = lib.mdDoc "IP address to serve DNS on.";
+            };
+
+            dns.port = mkOption {
+              type = types.port;
+              default = 53;
+              description = lib.mdDoc "Port number to serve DNS on.";
+            };
+
             settings = mkOption {
               type = format.type;
               default = {};
@@ -143,9 +161,9 @@ in
               '';
               example = literalExpression ''
                 {
-                  lighthouse.dns = {
-                    host = "0.0.0.0";
-                    port = 53;
+                  logging = {
+                    level = "info";
+                    format = "text;"
                   };
                 }
               '';
@@ -171,6 +189,11 @@ in
           lighthouse = {
             am_lighthouse = netCfg.isLighthouse;
             hosts = netCfg.lighthouses;
+            serve_dns = netCfg.serveDns;
+            dns = {
+              host = netCfg.dns.host;
+              port = netCfg.dns.port;
+            };
           };
           relay = {
             am_relay = netCfg.isRelay;
@@ -191,6 +214,7 @@ in
           };
         } netCfg.settings;
         configFile = format.generate "nebula-config-${netName}.yml" settings;
+        needsCapNetBindService = netCfg.listen.port < 1024 || (netCfg.serveDns && netCfg.dns.port < 1024);
         in
         {
           # Create the systemd service for Nebula.
@@ -205,8 +229,8 @@ in
               Restart = "always";
               ExecStart = "${netCfg.package}/bin/nebula -config ${configFile}";
               UMask = "0027";
-              CapabilityBoundingSet = "CAP_NET_ADMIN";
-              AmbientCapabilities = "CAP_NET_ADMIN";
+              CapabilityBoundingSet = [ "CAP_NET_ADMIN" ] ++ optional needsCapNetBindService "CAP_NET_BIND_SERVICE";
+              AmbientCapabilities = [ "CAP_NET_ADMIN" ] ++ optional needsCapNetBindService "CAP_NET_BIND_SERVICE";
               LockPersonality = true;
               NoNewPrivileges = true;
               PrivateDevices = false; # needs access to /dev/net/tun (below)
@@ -234,7 +258,7 @@ in
 
     # Open the chosen ports for UDP.
     networking.firewall.allowedUDPPorts =
-      unique (mapAttrsToList (netName: netCfg: netCfg.listen.port) enabledNetworks);
+      unique (flatten (mapAttrsToList (netName: netCfg: [netCfg.listen.port] ++ optional (netCfg.serveDns) netCfg.dns.port) enabledNetworks));
 
     # Create the service users and groups.
     users.users = mkMerge (mapAttrsToList (netName: netCfg:
