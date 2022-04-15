From: "alyokhin" <ipochto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Added sleep to prevent invalid source address error
Date: Fri, 15 Apr 2022 15:51:31 +0000
Message-ID: <168796.patch.bec3c038c2dd@nixpkgs.nixlore.dev>
In-Reply-To: <168796@nixpkgs.nixlore.dev>
References: <168796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168796/commits/bec3c038c2dd28b884704308be4a037b843996ab
X-GitHub-Login: ipochto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/network-interfaces-scripted.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
index 79279377289b..5132ab2ac62b 100644
--- a/nixos/modules/tasks/network-interfaces-scripted.nix
+++ b/nixos/modules/tasks/network-interfaces-scripted.nix
@@ -144,13 +144,15 @@ let
                     optionalString (cfg.defaultGateway.srcAddress != null)
                       "src ${cfg.defaultGateway.srcAddress}"} proto static
                 ''}
+                # without 'sleep' we have 'Invalid source address' error
                 ${optionalString (cfg.defaultGateway6 != null && cfg.defaultGateway6.address != "") ''
                   ${optionalString (cfg.defaultGateway6.interface != null) ''
                     ip -6 route replace ${cfg.defaultGateway6.address} dev ${cfg.defaultGateway6.interface} ${optionalString (cfg.defaultGateway6.metric != null)
                       "metric ${toString cfg.defaultGateway6.metric}"
                     } proto static
                   ''}
-                  ip -6 route replace default ${optionalString (cfg.defaultGateway6.metric != null)
+                  ${optionalString (cfg.defaultGateway6.srcAddress != null) 
+                    "sleep 2s && "}ip -6 route replace default ${optionalString (cfg.defaultGateway6.metric != null)
                       "metric ${toString cfg.defaultGateway6.metric}"
                     } via "${cfg.defaultGateway6.address}" ${
                     optionalString (cfg.defaultGatewayWindowSize != null)
