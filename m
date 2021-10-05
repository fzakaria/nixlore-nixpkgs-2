From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 71/79] nixos/containers-next: simplify networkd expressions, prohibit container host-side addrs when using a zone
Date: Tue, 05 Oct 2021 19:47:36 +0000
Message-ID: <140669.patch.b418f0e07c12@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/b418f0e07c126f94259e9402f4a66407eeb41021
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../containers-next/default.nix               | 30 ++++++++++---------
 1 file changed, 16 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/virtualisation/containers-next/default.nix b/nixos/modules/virtualisation/containers-next/default.nix
index dcd13f44065e..74ffe0e2fbec 100644
--- a/nixos/modules/virtualisation/containers-next/default.nix
+++ b/nixos/modules/virtualisation/containers-next/default.nix
@@ -371,7 +371,7 @@ in {
       { assertion = config.networking.useNetworkd;
         message = "Only networkd is supported!";
       }
-    ] ++ (foldlAttrs (acc: n: inst: acc ++ [
+    ] ++ foldlAttrs (acc: n: inst: acc ++ [
       { assertion = inst.zone != null -> (config.nixos.containers.zones != null && config.nixos.containers.zones?${inst.zone});
         message = ''
           No configuration found for zone `${inst.zone}'!
@@ -391,13 +391,19 @@ in {
           (affected: ${n})!
         '';
       }
-    ]) [ ] cfg);
+      { assertion = (inst.zone != null && inst.network != null) -> (inst.network.v4.static.hostAddresses ++ inst.network.v6.static.hostAddresses) == [];
+        message = ''
+          Container ${n} is in zone ${inst.zone}, but also attempts to define
+          it's one host-side addresses. Use the host-side addresses of the zone instead.
+        '';
+      }
+    ]) [ ] cfg;
 
     services = { inherit radvd; };
 
     systemd = {
-      network.networks = mkMerge
-        ((flip mapAttrsToList cfg (name: config: optionalAttrs (config.network != null && config.zone == null) {
+      network.networks =
+        foldlAttrs (acc: name: config: acc // optionalAttrs (config.network != null && config.zone == null) {
           "20-${ifacePrefix "veth"}-${name}" = {
             matchConfig = mkMatchCfg "veth" name;
             address = config.network.v4.addrPool
@@ -408,20 +414,16 @@ in {
                 config.network.v6.static.hostAddresses;
             networkConfig = mkNetworkCfg (config.network.v4.addrPool != []) config.network.v4.nat;
           };
-        }))
-        ++ (flip mapAttrsToList config.nixos.containers.zones (name: zone: {
+        }) { } cfg
+        // foldlAttrs (acc: name: zone: acc // {
           "20-${ifacePrefix "zone"}-${name}" = {
             matchConfig = mkMatchCfg "zone" name;
             address = zone.v4.addrPool
               ++ zone.v6.addrPool
-              ++ zone.hostAddresses
-              ++ (flatten (flip mapAttrsToList cfg
-                (name: config: optionals (config.zone != null && config.network != null)
-                  (config.network.v4.static.hostAddresses ++ config.network.v6.static.hostAddresses)
-                )));
+              ++ zone.hostAddresses;
             networkConfig = mkNetworkCfg true zone.v4.nat;
           };
-        })));
+        }) { } config.nixos.containers.zones;
 
       nspawn = mapAttrs (const mkContainer) images;
       targets.machines.wants = map (x: "systemd-nspawn@${x}.service") (attrNames cfg);
@@ -469,11 +471,11 @@ in {
             (mkIf (elem activation.strategy [ "reload" "dynamic" ]) {
               ExecReload = if activation.reloadScript != null
                 then "${activation.reloadScript}"
-                else "${pkgs.writeShellScriptBin "activate" ''
+                else "${pkgs.writeShellScript "activate" ''
                   pid=$(machinectl show ${container} --value --property Leader)
                   ${pkgs.util-linux}/bin/nsenter -t "$pid" -m -u -U -i -n -p \
                     -- ${images.${container}.container.config.system.build.toplevel}/bin/switch-to-configuration test
-                ''}/bin/activate";
+                ''}";
             })
           ];
         }
