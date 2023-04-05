From: "williamvds" <william@williamvds.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] dnsmasq: pass through config file as an option
Date: Wed, 05 Apr 2023 21:41:48 +0000
Message-ID: <224881.patch.cd68d5b2120c@nixpkgs.nixlore.dev>
In-Reply-To: <224881@nixpkgs.nixlore.dev>
References: <224881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224881/commits/cd68d5b2120ca5a25cfa368939b84e79fc7efa6f
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So that the pihole module reuse it. pihole-ftl is a fork of dnsmasq and its
configuration file is compatible.
---
 nixos/modules/services/networking/dnsmasq.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/dnsmasq.nix b/nixos/modules/services/networking/dnsmasq.nix
index e9052cdd3fae..2f9fb6c6f468 100644
--- a/nixos/modules/services/networking/dnsmasq.nix
+++ b/nixos/modules/services/networking/dnsmasq.nix
@@ -118,6 +118,12 @@ in
         '';
       };
 
+      configFile = mkOption {
+        type = types.package;
+        default = dnsmasqConf;
+        internal = true;
+      };
+
     };
 
   };
@@ -171,7 +177,7 @@ in
         serviceConfig = {
           Type = "dbus";
           BusName = "uk.org.thekelleys.dnsmasq";
-          ExecStart = "${dnsmasq}/bin/dnsmasq -k --enable-dbus --user=dnsmasq -C ${dnsmasqConf}";
+          ExecStart = "${dnsmasq}/bin/dnsmasq -k --enable-dbus --user=dnsmasq -C ${cfg.configFile}";
           ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
           PrivateTmp = true;
           ProtectSystem = true;
