From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/38] nixos/testing/network.nix: Fix specialisations onlyShorthand
Date: Fri, 16 Sep 2022 18:44:56 +0000
Message-ID: <191540.patch.f01fec409944@nixpkgs.nixlore.dev>
In-Reply-To: <191540@nixpkgs.nixlore.dev>
References: <191540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191540/commits/f01fec40994463da0157e8833969c37e4c03ba25
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing/network.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/nixos/lib/testing/network.nix b/nixos/lib/testing/network.nix
index c87abee30c93..4c00a0ba45d3 100644
--- a/nixos/lib/testing/network.nix
+++ b/nixos/lib/testing/network.nix
@@ -93,11 +93,15 @@ let
       specialisation = mkOption {
         type = types.attrsOf (types.submodule {
           options.configuration = mkOption {
-            type = types.submodule ({
-              config.virtualisation.test.nodeName =
-                # assert regular.config.virtualisation.test.nodeName != "configuration";
-                regular.config.virtualisation.test.nodeName;
-            });
+            type = types.submoduleWith {
+              modules = [
+                {
+                  config.virtualisation.test.nodeName =
+                    # assert regular.config.virtualisation.test.nodeName != "configuration";
+                    regular.config.virtualisation.test.nodeName;
+                }
+              ];
+            };
           };
         });
       };
