From: "Andrey Kuznetsov" <fear@loathing.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wireguard: wg-quick userspaceImplementation option
Date: Fri, 23 Apr 2021 16:19:43 +0000
Message-ID: <120357.patch.fce5e4c05b18@nixpkgs.nixlore.dev>
In-Reply-To: <120357@nixpkgs.nixlore.dev>
References: <120357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120357/commits/fce5e4c05b1863288db2ca095257d8495c1d63e2
X-GitHub-Login: onsails
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/wg-quick.nix  | 93 +++++++++++--------
 nixos/tests/wireguard/wg-quick.nix            | 42 ++++++++-
 2 files changed, 92 insertions(+), 43 deletions(-)

diff --git a/nixos/modules/services/networking/wg-quick.nix b/nixos/modules/services/networking/wg-quick.nix
index 02fe40a22a10..ec4d498de5ac 100644
--- a/nixos/modules/services/networking/wg-quick.nix
+++ b/nixos/modules/services/networking/wg-quick.nix
@@ -12,14 +12,14 @@ let
     options = {
       address = mkOption {
         example = [ "192.168.2.1/24" ];
-        default = [];
+        default = [ ];
         type = with types; listOf str;
         description = "The IP addresses of the interface.";
       };
 
       dns = mkOption {
         example = [ "192.168.2.2" ];
-        default = [];
+        default = [ ];
         type = with types; listOf str;
         description = "The IP addresses of DNS servers to configure.";
       };
@@ -125,10 +125,19 @@ let
       };
 
       peers = mkOption {
-        default = [];
+        default = [ ];
         description = "Peers linked to the interface.";
         type = with types; listOf (submodule peerOpts);
       };
+
+      userspaceImplementation = mkOption {
+        default = null;
+        example = "\${pkgs.boringtun}/bin/boringtun";
+        description = ''
+          Userspace WireGuard implementation
+        '';
+        type = types.nullOr types.str;
+      };
     };
   };
 
@@ -210,10 +219,10 @@ let
     let
       preUpFile = if values.preUp != "" then writeScriptFile "preUp.sh" values.preUp else null;
       postUp =
-            optional (values.privateKeyFile != null) "wg set ${name} private-key <(cat ${values.privateKeyFile})" ++
-            (concatMap (peer: optional (peer.presharedKeyFile != null) "wg set ${name} peer ${peer.publicKey} preshared-key <(cat ${peer.presharedKeyFile})") values.peers) ++
-            optional (values.postUp != null) values.postUp;
-      postUpFile = if postUp != [] then writeScriptFile "postUp.sh" (concatMapStringsSep "\n" (line: line) postUp) else null;
+        optional (values.privateKeyFile != null) "wg set ${name} private-key <(cat ${values.privateKeyFile})" ++
+        (concatMap (peer: optional (peer.presharedKeyFile != null) "wg set ${name} peer ${peer.publicKey} preshared-key <(cat ${peer.presharedKeyFile})") values.peers) ++
+        optional (values.postUp != null) values.postUp;
+      postUpFile = if postUp != [ ] then writeScriptFile "postUp.sh" (concatMapStringsSep "\n" (line: line) postUp) else null;
       preDownFile = if values.preDown != "" then writeScriptFile "preDown.sh" values.preDown else null;
       postDownFile = if values.postDown != "" then writeScriptFile "postDown.sh" values.postDown else null;
       configDir = pkgs.writeTextFile {
@@ -221,32 +230,34 @@ let
         executable = false;
         destination = "/${name}.conf";
         text =
-        ''
-        [interface]
-        ${concatMapStringsSep "\n" (address:
-          "Address = ${address}"
-        ) values.address}
-        ${concatMapStringsSep "\n" (dns:
-          "DNS = ${dns}"
-        ) values.dns}
-        '' +
-        optionalString (values.table != null) "Table = ${values.table}\n" +
-        optionalString (values.mtu != null) "MTU = ${toString values.mtu}\n" +
-        optionalString (values.privateKey != null) "PrivateKey = ${values.privateKey}\n" +
-        optionalString (values.listenPort != null) "ListenPort = ${toString values.listenPort}\n" +
-        optionalString (preUpFile != null) "PreUp = ${preUpFile}\n" +
-        optionalString (postUpFile != null) "PostUp = ${postUpFile}\n" +
-        optionalString (preDownFile != null) "PreDown = ${preDownFile}\n" +
-        optionalString (postDownFile != null) "PostDown = ${postDownFile}\n" +
-        concatMapStringsSep "\n" (peer:
-          assert assertMsg (!((peer.presharedKeyFile != null) && (peer.presharedKey != null))) "Only one of presharedKey or presharedKeyFile may be set";
-          "[Peer]\n" +
-          "PublicKey = ${peer.publicKey}\n" +
-          optionalString (peer.presharedKey != null) "PresharedKey = ${peer.presharedKey}\n" +
-          optionalString (peer.endpoint != null) "Endpoint = ${peer.endpoint}\n" +
-          optionalString (peer.persistentKeepalive != null) "PersistentKeepalive = ${toString peer.persistentKeepalive}\n" +
-          optionalString (peer.allowedIPs != []) "AllowedIPs = ${concatStringsSep "," peer.allowedIPs}\n"
-        ) values.peers;
+          ''
+            [interface]
+            ${concatMapStringsSep "\n" (address:
+              "Address = ${address}"
+            ) values.address}
+            ${concatMapStringsSep "\n" (dns:
+              "DNS = ${dns}"
+            ) values.dns}
+          '' +
+          optionalString (values.table != null) "Table = ${values.table}\n" +
+          optionalString (values.mtu != null) "MTU = ${toString values.mtu}\n" +
+          optionalString (values.privateKey != null) "PrivateKey = ${values.privateKey}\n" +
+          optionalString (values.listenPort != null) "ListenPort = ${toString values.listenPort}\n" +
+          optionalString (preUpFile != null) "PreUp = ${preUpFile}\n" +
+          optionalString (postUpFile != null) "PostUp = ${postUpFile}\n" +
+          optionalString (preDownFile != null) "PreDown = ${preDownFile}\n" +
+          optionalString (postDownFile != null) "PostDown = ${postDownFile}\n" +
+          concatMapStringsSep "\n"
+            (peer:
+              assert assertMsg (!((peer.presharedKeyFile != null) && (peer.presharedKey != null))) "Only one of presharedKey or presharedKeyFile may be set";
+              "[Peer]\n" +
+              "PublicKey = ${peer.publicKey}\n" +
+              optionalString (peer.presharedKey != null) "PresharedKey = ${peer.presharedKey}\n" +
+              optionalString (peer.endpoint != null) "Endpoint = ${peer.endpoint}\n" +
+              optionalString (peer.persistentKeepalive != null) "PersistentKeepalive = ${toString peer.persistentKeepalive}\n" +
+              optionalString (peer.allowedIPs != [ ]) "AllowedIPs = ${concatStringsSep "," peer.allowedIPs}\n"
+            )
+            values.peers;
       };
       configPath = "${configDir}/${name}.conf";
     in
@@ -266,6 +277,7 @@ let
 
         script = ''
           ${optionalString (!config.boot.isContainer) "modprobe wireguard"}
+          ${optionalString (values.userspaceImplementation != null) "export WG_QUICK_USERSPACE_IMPLEMENTATION=${values.userspaceImplementation}"}
           wg-quick up ${configPath}
         '';
 
@@ -273,7 +285,8 @@ let
           wg-quick down ${configPath}
         '';
       };
-in {
+in
+{
 
   ###### interface
 
@@ -281,15 +294,17 @@ in {
     networking.wg-quick = {
       interfaces = mkOption {
         description = "Wireguard interfaces.";
-        default = {};
+        default = { };
         example = {
           wg0 = {
             address = [ "192.168.20.4/24" ];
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
@@ -301,7 +316,7 @@ in {
 
   ###### implementation
 
-  config = mkIf (cfg.interfaces != {}) {
+  config = mkIf (cfg.interfaces != { }) {
     boot.extraModulePackages = optional (versionOlder kernel.kernel.version "5.6") kernel.wireguard;
     environment.systemPackages = [ pkgs.wireguard-tools ];
     # This is forced to false for now because the default "--validmark" rpfilter we apply on reverse path filtering
diff --git a/nixos/tests/wireguard/wg-quick.nix b/nixos/tests/wireguard/wg-quick.nix
index 8cf8c307de38..7819b39ff9f5 100644
--- a/nixos/tests/wireguard/wg-quick.nix
+++ b/nixos/tests/wireguard/wg-quick.nix
@@ -24,11 +24,19 @@ import ../make-test-python.nix ({ pkgs, lib, ... }:
 
             inherit (wg-snakeoil-keys.peer0) privateKey;
 
-            peers = lib.singleton {
-              allowedIPs = [ "10.23.42.2/32" "fc00::2/128" ];
+            peers = [
+              {
+                allowedIPs = [ "10.23.42.2/32" "fc00::2/128" ];
 
-              inherit (wg-snakeoil-keys.peer1) publicKey;
-            };
+                inherit (wg-snakeoil-keys.peer1) publicKey;
+              }
+
+              {
+                allowedIPs = [ "10.23.42.3/32" "fc00::3/128" ];
+
+                inherit (wg-snakeoil-keys.peer1) publicKey;
+              }
+            ];
           };
         };
       };
@@ -52,6 +60,28 @@ import ../make-test-python.nix ({ pkgs, lib, ... }:
           };
         };
       };
+
+      peer2 = peer {
+        ip4 = "192.168.0.3";
+        ip6 = "fd00::3";
+        extraConfig = {
+          boot = lib.mkIf (kernelPackages != null) { inherit kernelPackages; };
+          networking.wg-quick.interfaces.wg0 = {
+            userspaceImplementation = "${pkgs.boringtun}/bin/boringtun";
+
+            address = [ "10.23.42.3/32" "fc00::3/128" ];
+            inherit (wg-snakeoil-keys.peer1) privateKey;
+
+            peers = lib.singleton {
+              allowedIPs = [ "0.0.0.0/0" "::/0" ];
+              endpoint = "192.168.0.1:23542";
+              persistentKeepalive = 25;
+
+              inherit (wg-snakeoil-keys.peer0) publicKey;
+            };
+          };
+        };
+      };
     };
 
     testScript = ''
@@ -59,9 +89,13 @@ import ../make-test-python.nix ({ pkgs, lib, ... }:
 
       peer0.wait_for_unit("wg-quick-wg0.service")
       peer1.wait_for_unit("wg-quick-wg0.service")
+      peer2.wait_for_unit("wg-quick-wg0.service")
 
       peer1.succeed("ping -c5 fc00::1")
       peer1.succeed("ping -c5 10.23.42.1")
+
+      peer2.succeed("ping -c5 fc00::1")
+      peer2.succeed("ping -c5 10.23.42.1")
     '';
   }
 )
