From: "Hans Christian Schmitz" <git@hcsch.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/systemd-resolved: support opening firewall for mdns, llmnr
Date: Tue, 17 Jan 2023 01:29:09 +0000
Message-ID: <211169.patch.eb8bfbe4f9b0@nixpkgs.nixlore.dev>
In-Reply-To: <211169@nixpkgs.nixlore.dev>
References: <211169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211169/commits/eb8bfbe4f9b01ca00dd5203c3b3c4ebab645942b
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/resolved.nix | 57 ++++++++++++++++++++++++--
 1 file changed, 53 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
index 0c88ec4e3226..778ad8a27629 100644
--- a/nixos/modules/system/boot/resolved.nix
+++ b/nixos/modules/system/boot/resolved.nix
@@ -7,6 +7,45 @@ let
   dnsmasqResolve = config.services.dnsmasq.enable &&
                    config.services.dnsmasq.resolveLocalQueries;
 
+  zeroConfOpts = [ "true" "resolve" "false" ];
+
+  zeroConfOptsType = types.enum zeroConfOpts;
+
+  zeroConfDetailedOptsType = types.submodule {
+    options = {
+      enable = {
+        type = zeroConfOptsType;
+      };
+      openFirewall = {
+        type = types.bool;
+        description = lib.mdDoc ''
+          Whether to open the firewall for the required UDP port.
+          Disabling this setting also disables discovering of network devices via the protocol.
+        '';
+      };
+    };
+  };
+
+  zeroConfEnable = { option }:
+    if builtins.elem option zeroConfOpts then
+      option
+    else
+      option.enable;
+
+  zeroConfOpenFirewall = { option }:
+    if builtins.elem option zeroConfOpts then
+      false
+    else
+      option.openFirewall;
+
+  mdnsEnable = zeroConfEnable cfg.mdns;
+
+  mdnsOpenFirewall = zeroConfOpenFirewall cfg.mdns;
+
+  llmnrEnable = zeroConfEnable cfg.llmnr;
+
+  llmnrOpenFirewall = zeroConfOpenFirewall cfg.llmnr;
+
 in
 {
 
@@ -51,7 +90,7 @@ in
     services.resolved.mdns = mkOption {
       default = "true";
       example = "false";
-      type = types.enum [ "true" "resolve" "false" ];
+      type = types.either zeroConfOptsType zeroConfDetailedOptsType;
       description = lib.mdDoc ''
         Controls Multicast DNS support (RFC 6762[2]) on the local host.
 
@@ -65,7 +104,7 @@ in
     services.resolved.llmnr = mkOption {
       default = "true";
       example = "false";
-      type = types.enum [ "true" "resolve" "false" ];
+      type = types.either zeroConfOptsType zeroConfDetailedOptsType;
       description = lib.mdDoc ''
         Controls Link-Local Multicast Name Resolution support
         (RFC 4795) on the local host.
@@ -144,8 +183,8 @@ in
           "FallbackDNS=${concatStringsSep " " cfg.fallbackDns}"}
         ${optionalString (cfg.domains != [])
           "Domains=${concatStringsSep " " cfg.domains}"}
-        MulticastDNS=${cfg.mdns}
-        LLMNR=${cfg.llmnr}
+        MulticastDNS=${mdnsEnable}
+        LLMNR=${llmnrEnable}
         DNSSEC=${cfg.dnssec}
         ${config.services.resolved.extraConfig}
       '';
@@ -162,6 +201,16 @@ in
 
     networking.resolvconf.package = pkgs.systemd;
 
+    networking.firewall = lib.mkMerge [
+      (mkIf mdnsOpenFirewall {
+        allowedUDPPorts = [ 5353 ];
+      })
+
+      (mkIf llmnrOpenFirewall {
+        allowedUDPPorts = [ 5355 ];
+      })
+    ];
+
   };
 
 }
