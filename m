From: "alyokhin" <ipochto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Added options for defaultGateway definition to specify which of several defined ip addresses use as source address for outgoing connections.
Date: Fri, 15 Apr 2022 15:51:30 +0000
Message-ID: <168796.patch.41cf3ee2ba83@nixpkgs.nixlore.dev>
In-Reply-To: <168796@nixpkgs.nixlore.dev>
References: <168796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168796/commits/41cf3ee2ba834de9ef15e57376a14caafcbdc6e5
X-GitHub-Login: ipochto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/network-interfaces-scripted.nix |  8 ++++++--
 nixos/modules/tasks/network-interfaces.nix          | 10 ++++++++++
 2 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
index b0f160c1dbf9..79279377289b 100644
--- a/nixos/modules/tasks/network-interfaces-scripted.nix
+++ b/nixos/modules/tasks/network-interfaces-scripted.nix
@@ -140,7 +140,9 @@ let
                     optionalString (cfg.defaultGatewayWindowSize != null)
                       "window ${toString cfg.defaultGatewayWindowSize}"} ${
                     optionalString (cfg.defaultGateway.interface != null)
-                      "dev ${cfg.defaultGateway.interface}"} proto static
+                      "dev ${cfg.defaultGateway.interface}"} ${
+                    optionalString (cfg.defaultGateway.srcAddress != null)
+                      "src ${cfg.defaultGateway.srcAddress}"} proto static
                 ''}
                 ${optionalString (cfg.defaultGateway6 != null && cfg.defaultGateway6.address != "") ''
                   ${optionalString (cfg.defaultGateway6.interface != null) ''
@@ -154,7 +156,9 @@ let
                     optionalString (cfg.defaultGatewayWindowSize != null)
                       "window ${toString cfg.defaultGatewayWindowSize}"} ${
                     optionalString (cfg.defaultGateway6.interface != null)
-                      "dev ${cfg.defaultGateway6.interface}"} proto static
+                      "dev ${cfg.defaultGateway6.interface}"} ${
+                    optionalString (cfg.defaultGateway6.srcAddress != null)
+                      "src ${cfg.defaultGateway6.srcAddress}"} proto static
                 ''}
               '';
           };
diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index 8ca4ad7b7d86..1ab4916b710e 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -139,6 +139,16 @@ let
         description = "The default gateway metric/preference.";
       };
 
+      srcAddress= mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        example = "1.1.1.1";
+        description = ''
+          If the interface has several ip addresses we can select by this option
+          which of them will be used as the source address for outgoing connections";
+        '';
+      };
+
     };
 
   };
