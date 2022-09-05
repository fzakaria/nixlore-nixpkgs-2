From: "Brad Langhorst" <langhorst@neb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/domoticz: opens firewall for specified port
Date: Mon, 05 Sep 2022 00:07:14 +0000
Message-ID: <189782.patch.93f8c340a47e@nixpkgs.nixlore.dev>
In-Reply-To: <189782@nixpkgs.nixlore.dev>
References: <189782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189782/commits/93f8c340a47e9c89e1411ec0e8e34583a4dfa280
X-GitHub-Login: bwlang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/domoticz.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/services/misc/domoticz.nix b/nixos/modules/services/misc/domoticz.nix
index 3358b4de466a..7f3fb4edd054 100644
--- a/nixos/modules/services/misc/domoticz.nix
+++ b/nixos/modules/services/misc/domoticz.nix
@@ -26,6 +26,14 @@ in {
         description = lib.mdDoc "Port to bind to for HTTP, set to 0 to disable HTTP.";
       };
 
+      openFirewall = mkOption {
+        type = types.bool;
+        default = false;
+        description = lib.mdDoc ''
+          Open ports in the firewall for domoticz.
+        '';
+      };
+
     };
 
   };
@@ -46,6 +54,9 @@ in {
       };
     };
 
+    networking.firewall = mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.port ];
+    };
   };
 
 }
