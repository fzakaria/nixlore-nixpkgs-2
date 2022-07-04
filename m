From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/57] nixos/testing/network.nix: Fix specialisations onlyShorthand
Date: Mon, 04 Jul 2022 02:13:22 +0000
Message-ID: <180071.patch.ad1470537bfb@nixpkgs.nixlore.dev>
In-Reply-To: <180071@nixpkgs.nixlore.dev>
References: <180071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180071/commits/ad1470537bfbefef85b1be183258886ee044657d
X-GitHub-Login: andrew-hoff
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
