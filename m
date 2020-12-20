From: "Victor Nawothnig" <Victor.Nawothnig@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Allow customizing config.gateway.json
Date: Sun, 20 Dec 2020 23:50:31 +0000
Message-ID: <107296.patch.6794e0965858@nixpkgs.nixlore.dev>
In-Reply-To: <107296@nixpkgs.nixlore.dev>
References: <107296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107296/commits/6794e09658588b77b544948ea0e5494fafca7ec5
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/unifi.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/nixos/modules/services/networking/unifi.nix b/nixos/modules/services/networking/unifi.nix
index a683c537f05b..e8489878c036 100644
--- a/nixos/modules/services/networking/unifi.nix
+++ b/nixos/modules/services/networking/unifi.nix
@@ -13,6 +13,21 @@ in
 {
 
   options = {
+    services.unifi.sites = mkOption {
+      description = "Site configuration";
+      default = {};
+      example = { default = { system.conntrack.timeout.tcp.close = "20"; }; };
+      type = with types; attrsOf (submodule {
+        options = {
+          configGateway = mkOption {
+            type = types.either types.str types.attrs;
+            description = ''
+              The gateway configuration as per https://help.ui.com/hc/en-us/articles/215458888-UniFi-USG-Advanced-Configuration-Using-config-gateway-json.
+            '';
+          };
+        };
+      });
+    };
 
     services.unifi.enable = mkOption {
       type = types.bool;
