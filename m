From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/wireguard: formatting
Date: Tue, 15 Feb 2022 02:43:12 +0000
Message-ID: <160086.patch.f0bca1192627@nixpkgs.nixlore.dev>
In-Reply-To: <160086@nixpkgs.nixlore.dev>
References: <160086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160086/commits/f0bca1192627201f17e5f227a9eef7c6aa103e7e
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use nixpkgs-fmt to format the files we'll be changing.

Signed-off-by: Otavio Salvador <otavio@ossystems.com.br>
---
 .../modules/services/networking/wireguard.nix | 215 ++++++++++--------
 nixos/tests/wireguard/basic.nix               |  11 +-
 2 files changed, 124 insertions(+), 102 deletions(-)

diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
index 9017c53f4e56..eb5e3ea193c9 100644
--- a/nixos/modules/services/networking/wireguard.nix
+++ b/nixos/modules/services/networking/wireguard.nix
@@ -17,7 +17,7 @@ let
 
       ips = mkOption {
         example = [ "192.168.2.1/24" ];
-        default = [];
+        default = [ ];
         type = with types; listOf str;
         description = lib.mdDoc "The IP addresses of the interface.";
       };
@@ -100,7 +100,7 @@ let
       };
 
       peers = mkOption {
-        default = [];
+        default = [ ];
         description = lib.mdDoc "Peers linked to the interface.";
         type = with types; listOf (submodule peerOpts);
       };
@@ -273,19 +273,19 @@ let
   peerUnitServiceName = interfaceName: publicKey: dynamicRefreshEnabled:
     let
       keyToUnitName = replaceChars
-        [ "/" "-"    " "     "+"     "="      ]
+        [ "/" "-" " " "+" "=" ]
         [ "-" "\\x2d" "\\x20" "\\x2b" "\\x3d" ];
       unitName = keyToUnitName publicKey;
       refreshSuffix = optionalString dynamicRefreshEnabled "-refresh";
     in
-      "wireguard-${interfaceName}-peer-${unitName}${refreshSuffix}";
+    "wireguard-${interfaceName}-peer-${unitName}${refreshSuffix}";
 
   generatePeerUnit = { interfaceName, interfaceCfg, peer }:
     let
       psk =
         if peer.presharedKey != null
-          then pkgs.writeText "wg-psk" peer.presharedKey
-          else peer.presharedKeyFile;
+        then pkgs.writeText "wg-psk" peer.presharedKey
+        else peer.presharedKeyFile;
       src = interfaceCfg.socketNamespace;
       dst = interfaceCfg.interfaceNamespace;
       ip = nsWrap "ip" src dst;
@@ -295,7 +295,8 @@ let
       # to avoid that the same service switches `Type` (`oneshot` vs `simple`),
       # with the intent to make scripting more obvious.
       serviceName = peerUnitServiceName interfaceName peer.publicKey dynamicRefreshEnabled;
-    in nameValuePair serviceName
+    in
+    nameValuePair serviceName
       {
         description = "WireGuard Peer - ${interfaceName} - ${peer.publicKey}";
         requires = [ "wireguard-${interfaceName}.service" ];
@@ -308,71 +309,78 @@ let
 
         serviceConfig =
           if !dynamicRefreshEnabled
-            then
-              {
-                Type = "oneshot";
-                RemainAfterExit = true;
-              }
-            else
-              {
-                Type = "simple"; # re-executes 'wg' indefinitely
-                # Note that `Type = "oneshot"` services with `RemainAfterExit = true`
-                # cannot be used with systemd timers (see `man systemd.timer`),
-                # which is why `simple` with a loop is the best choice here.
-                # It also makes starting and stopping easiest.
-              };
-
-        script = let
-          wg_setup = concatStringsSep " " (
-            [ ''${wg} set ${interfaceName} peer "${peer.publicKey}"'' ]
-            ++ optional (psk != null) ''preshared-key "${psk}"''
-            ++ optional (peer.endpoint != null) ''endpoint "${peer.endpoint}"''
-            ++ optional (peer.persistentKeepalive != null) ''persistent-keepalive "${toString peer.persistentKeepalive}"''
-            ++ optional (peer.allowedIPs != []) ''allowed-ips "${concatStringsSep "," peer.allowedIPs}"''
-          );
-          route_setup =
-            optionalString interfaceCfg.allowedIPsAsRoutes
+          then
+            {
+              Type = "oneshot";
+              RemainAfterExit = true;
+            }
+          else
+            {
+              Type = "simple"; # re-executes 'wg' indefinitely
+              # Note that `Type = "oneshot"` services with `RemainAfterExit = true`
+              # cannot be used with systemd timers (see `man systemd.timer`),
+              # which is why `simple` with a loop is the best choice here.
+              # It also makes starting and stopping easiest.
+            };
+
+        script =
+          let
+            wg_setup = concatStringsSep " " (
+              [ ''${wg} set ${interfaceName} peer "${peer.publicKey}"'' ]
+              ++ optional (psk != null) ''preshared-key "${psk}"''
+              ++ optional (peer.endpoint != null) ''endpoint "${peer.endpoint}"''
+              ++ optional (peer.persistentKeepalive != null) ''persistent-keepalive "${toString peer.persistentKeepalive}"''
+              ++ optional (peer.allowedIPs != [ ]) ''allowed-ips "${concatStringsSep "," peer.allowedIPs}"''
+            );
+            route_setup =
+              optionalString interfaceCfg.allowedIPsAsRoutes
+                (concatMapStringsSep "\n"
+                  (allowedIP:
+                    ''${ip} route replace "${allowedIP}" dev "${interfaceName}" table "${interfaceCfg.table}"''
+                  )
+                  peer.allowedIPs);
+          in
+          ''
+            ${wg_setup}
+            ${route_setup}
+
+            ${optionalString (peer.dynamicEndpointRefreshSeconds != 0) ''
+              # Re-execute 'wg' periodically to notice DNS / hostname changes.
+              # Note this will not time out on transient DNS failures such as DNS names
+              # because we have set 'WG_ENDPOINT_RESOLUTION_RETRIES=infinity'.
+              # Also note that 'wg' limits its maximum retry delay to 20 seconds as of writing.
+              while ${wg_setup}; do
+                sleep "${toString peer.dynamicEndpointRefreshSeconds}";
+              done
+            ''}
+          '';
+
+        postStop =
+          let
+            route_destroy = optionalString interfaceCfg.allowedIPsAsRoutes
               (concatMapStringsSep "\n"
                 (allowedIP:
-                  ''${ip} route replace "${allowedIP}" dev "${interfaceName}" table "${interfaceCfg.table}"''
-                ) peer.allowedIPs);
-        in ''
-          ${wg_setup}
-          ${route_setup}
-
-          ${optionalString (peer.dynamicEndpointRefreshSeconds != 0) ''
-            # Re-execute 'wg' periodically to notice DNS / hostname changes.
-            # Note this will not time out on transient DNS failures such as DNS names
-            # because we have set 'WG_ENDPOINT_RESOLUTION_RETRIES=infinity'.
-            # Also note that 'wg' limits its maximum retry delay to 20 seconds as of writing.
-            while ${wg_setup}; do
-              sleep "${toString peer.dynamicEndpointRefreshSeconds}";
-            done
-          ''}
-        '';
-
-        postStop = let
-          route_destroy = optionalString interfaceCfg.allowedIPsAsRoutes
-            (concatMapStringsSep "\n"
-              (allowedIP:
-                ''${ip} route delete "${allowedIP}" dev "${interfaceName}" table "${interfaceCfg.table}"''
-              ) peer.allowedIPs);
-        in ''
-          ${wg} set "${interfaceName}" peer "${peer.publicKey}" remove
-          ${route_destroy}
-        '';
+                  ''${ip} route delete "${allowedIP}" dev "${interfaceName}" table "${interfaceCfg.table}"''
+                )
+                peer.allowedIPs);
+          in
+          ''
+            ${wg} set "${interfaceName}" peer "${peer.publicKey}" remove
+            ${route_destroy}
+          '';
       };
 
   generateInterfaceUnit = name: values:
     # exactly one way to specify the private key must be set
     #assert (values.privateKey != null) != (values.privateKeyFile != null);
-    let privKey = if values.privateKeyFile != null then values.privateKeyFile else pkgs.writeText "wg-key" values.privateKey;
-        src = values.socketNamespace;
-        dst = values.interfaceNamespace;
-        ipPreMove  = nsWrap "ip" src null;
-        ipPostMove = nsWrap "ip" src dst;
-        wg = nsWrap "wg" src dst;
-        ns = if dst == "init" then "1" else dst;
+    let
+      privKey = if values.privateKeyFile != null then values.privateKeyFile else pkgs.writeText "wg-key" values.privateKey;
+      src = values.socketNamespace;
+      dst = values.interfaceNamespace;
+      ipPreMove = nsWrap "ip" src null;
+      ipPostMove = nsWrap "ip" src dst;
+      wg = nsWrap "wg" src dst;
+      ns = if dst == "init" then "1" else dst;
 
     in
     nameValuePair "wireguard-${name}"
@@ -423,7 +431,7 @@ let
       nsList = filter (ns: ns != null) [ src dst ];
       ns = last nsList;
     in
-      if (length nsList > 0 && ns != "init") then ''ip netns exec "${ns}" "${cmd}"'' else cmd;
+    if (length nsList > 0 && ns != "init") then ''ip netns exec "${ns}" "${cmd}"'' else cmd;
 in
 
 {
@@ -438,22 +446,24 @@ in
         description = lib.mdDoc "Whether to enable WireGuard.";
         type = types.bool;
         # 2019-05-25: Backwards compatibility.
-        default = cfg.interfaces != {};
+        default = cfg.interfaces != { };
         defaultText = literalExpression "config.${opt.interfaces} != { }";
         example = true;
       };
 
       interfaces = mkOption {
         description = lib.mdDoc "WireGuard interfaces.";
-        default = {};
+        default = { };
         example = {
           wg0 = {
             ips = [ "192.168.20.4/24" ];
             privateKey = "yAnz5TF+lXXJte14tji3zlMNq+hd2rYUIgJBgB3fBmk=";
             peers = [
-              { allowedIPs = [ "192.168.20.1/32" ];
-                publicKey  = "xTIBA5rboUvnH4htodjb6e697QjLERt1NAB4mZqp8Dg=";
-                endpoint   = "demo.wireguard.io:12913"; }
+              {
+                allowedIPs = [ "192.168.20.1/32" ];
+                publicKey = "xTIBA5rboUvnH4htodjb6e697QjLERt1NAB4mZqp8Dg=";
+                endpoint = "demo.wireguard.io:12913";
+              }
             ];
           };
         };
@@ -467,37 +477,48 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable (let
-    all_peers = flatten
-      (mapAttrsToList (interfaceName: interfaceCfg:
-        map (peer: { inherit interfaceName interfaceCfg peer;}) interfaceCfg.peers
-      ) cfg.interfaces);
-  in {
-
-    assertions = (attrValues (
-        mapAttrs (name: value: {
-          assertion = (value.privateKey != null) != (value.privateKeyFile != null);
-          message = "Either networking.wireguard.interfaces.${name}.privateKey or networking.wireguard.interfaces.${name}.privateKeyFile must be set.";
-        }) cfg.interfaces))
+  config = mkIf cfg.enable (
+    let
+      all_peers = flatten
+        (mapAttrsToList
+          (interfaceName: interfaceCfg:
+            map (peer: { inherit interfaceName interfaceCfg peer; }) interfaceCfg.peers
+          )
+          cfg.interfaces);
+    in
+    {
+
+      assertions = (attrValues (
+        mapAttrs
+          (name: value: {
+            assertion = (value.privateKey != null) != (value.privateKeyFile != null);
+            message = "Either networking.wireguard.interfaces.${name}.privateKey or networking.wireguard.interfaces.${name}.privateKeyFile must be set.";
+          })
+          cfg.interfaces))
       ++ (attrValues (
-        mapAttrs (name: value: {
-          assertion = value.generatePrivateKeyFile -> (value.privateKey == null);
-          message = "networking.wireguard.interfaces.${name}.generatePrivateKeyFile must not be set if networking.wireguard.interfaces.${name}.privateKey is set.";
-        }) cfg.interfaces))
-        ++ map ({ interfaceName, peer, ... }: {
+        mapAttrs
+          (name: value: {
+            assertion = value.generatePrivateKeyFile -> (value.privateKey == null);
+            message = "networking.wireguard.interfaces.${name}.generatePrivateKeyFile must not be set if networking.wireguard.interfaces.${name}.privateKey is set.";
+          })
+          cfg.interfaces))
+      ++ map
+        ({ interfaceName, peer, ... }: {
           assertion = (peer.presharedKey == null) || (peer.presharedKeyFile == null);
           message = "networking.wireguard.interfaces.${interfaceName} peer «${peer.publicKey}» has both presharedKey and presharedKeyFile set, but only one can be used.";
-        }) all_peers;
+        })
+        all_peers;
 
-    boot.extraModulePackages = optional (versionOlder kernel.kernel.version "5.6") kernel.wireguard;
-    environment.systemPackages = [ pkgs.wireguard-tools ];
+      boot.extraModulePackages = optional (versionOlder kernel.kernel.version "5.6") kernel.wireguard;
+      environment.systemPackages = [ pkgs.wireguard-tools ];
 
-    systemd.services =
-      (mapAttrs' generateInterfaceUnit cfg.interfaces)
-      // (listToAttrs (map generatePeerUnit all_peers))
-      // (mapAttrs' generateKeyServiceUnit
-      (filterAttrs (name: value: value.generatePrivateKeyFile) cfg.interfaces));
+      systemd.services =
+        (mapAttrs' generateInterfaceUnit cfg.interfaces)
+        // (listToAttrs (map generatePeerUnit all_peers))
+        // (mapAttrs' generateKeyServiceUnit
+          (filterAttrs (name: value: value.generatePrivateKeyFile) cfg.interfaces));
 
-  });
+    }
+  );
 
 }
diff --git a/nixos/tests/wireguard/basic.nix b/nixos/tests/wireguard/basic.nix
index 36ab226cde0e..62816c0b4556 100644
--- a/nixos/tests/wireguard/basic.nix
+++ b/nixos/tests/wireguard/basic.nix
@@ -1,5 +1,5 @@
 { kernelPackages ? null }:
-import ../make-test-python.nix ({ pkgs, lib, ...} :
+import ../make-test-python.nix ({ pkgs, lib, ... }:
   let
     wg-snakeoil-keys = import ./snakeoil-keys.nix;
     peer = (import ./make-peer.nix) { inherit lib; };
@@ -52,10 +52,11 @@ import ../make-test-python.nix ({ pkgs, lib, ...} :
               inherit (wg-snakeoil-keys.peer0) publicKey;
             };
 
-            postSetup = let inherit (pkgs) iproute2; in ''
-              ${iproute2}/bin/ip route replace 10.23.42.1/32 dev wg0
-              ${iproute2}/bin/ip route replace fc00::1/128 dev wg0
-            '';
+            postSetup = let inherit (pkgs) iproute2; in
+              ''
+                ${iproute2}/bin/ip route replace 10.23.42.1/32 dev wg0
+                ${iproute2}/bin/ip route replace fc00::1/128 dev wg0
+              '';
           };
         };
       };
