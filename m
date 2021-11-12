From: "Brian Matheson" <bmath@brianmatheson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add knob for client side tls support
Date: Fri, 12 Nov 2021 21:22:10 +0000
Message-ID: <145685.patch.5f8ecf282362@nixpkgs.nixlore.dev>
In-Reply-To: <145685@nixpkgs.nixlore.dev>
References: <145685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145685/commits/5f8ecf282362db2340026256d32e4eece7d1788a
X-GitHub-Login: bmath-nyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/synergy.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/synergy.nix b/nixos/modules/services/misc/synergy.nix
index d6cd5d7f0d66..8f6e55a07e9d 100644
--- a/nixos/modules/services/misc/synergy.nix
+++ b/nixos/modules/services/misc/synergy.nix
@@ -42,6 +42,13 @@ in
           type = types.bool;
           description = "Whether the Synergy client should be started automatically.";
         };
+        tls = {
+          enable = mkOption {
+            type = types.bool;
+            default = false;
+            description = "Whether TLS encryption should be used.";
+          };
+        };
       };
 
       server = {
@@ -105,7 +112,7 @@ in
         description = "Synergy client";
         wantedBy = optional cfgC.autoStart "graphical-session.target";
         path = [ pkgs.synergy ];
-        serviceConfig.ExecStart = ''${pkgs.synergy}/bin/synergyc -f ${optionalString (cfgC.screenName != "") "-n ${cfgC.screenName}"} ${cfgC.serverAddress}'';
+        serviceConfig.ExecStart = ''${pkgs.synergy}/bin/synergyc -f ${optionalString (cfgC.screenName != "") "-n ${cfgC.screenName}"} ${optionalString cfgC.tls.enable " --enable-crypto "} ${cfgC.serverAddress}'';
         serviceConfig.Restart = "on-failure";
       };
     })
