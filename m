From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] strongswan module: add extraConfig option
Date: Thu, 23 Jul 2020 17:54:32 +0000
Message-ID: <93713.patch.583fb1986be3@nixpkgs.nixlore.dev>
In-Reply-To: <93713@nixpkgs.nixlore.dev>
References: <93713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93713/commits/583fb1986be3c619c80ae459dcd63bf6f4f84853
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/strongswan.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/strongswan.nix b/nixos/modules/services/networking/strongswan.nix
index e3a97207be7f..ff6e9f5be042 100644
--- a/nixos/modules/services/networking/strongswan.nix
+++ b/nixos/modules/services/networking/strongswan.nix
@@ -32,7 +32,7 @@ let
       ${caConf}
     '';
 
-  strongswanConf = {setup, connections, ca, secretsFile, managePlugins, enabledPlugins}: toFile "strongswan.conf" ''
+  strongswanConf = {setup, connections, ca, secretsFile, managePlugins, enabledPlugins, extraConfig}: toFile "strongswan.conf" ''
     charon {
       ${if managePlugins then "load_modular = no" else ""}
       ${if managePlugins then ("load = " + (concatStringsSep " " enabledPlugins)) else ""}
@@ -46,6 +46,8 @@ let
     starter {
       config_file = ${ipsecConf { inherit setup connections ca; }}
     }
+
+    ${extraConfig}
   '';
 
 in
@@ -135,6 +137,14 @@ in
         <option>managePlugins</option> is true.
       '';
     };
+
+    extraConfig = mkOption {
+      type = types.lines;
+      default = "";
+      description = ''
+        Literal string to append to strongswan.conf.
+      '';
+    };
   };
 
 
@@ -155,7 +165,7 @@ in
       path = with pkgs; [ kmod iproute2 iptables util-linux ]; # XXX Linux
       after = [ "network-online.target" ];
       environment = {
-        STRONGSWAN_CONF = strongswanConf { inherit setup connections ca secretsFile managePlugins enabledPlugins; };
+        STRONGSWAN_CONF = strongswanConf { inherit setup connections ca secretsFile managePlugins enabledPlugins extraConfig; };
       };
       serviceConfig = {
         ExecStart  = "${pkgs.strongswan}/sbin/ipsec start --nofork";
