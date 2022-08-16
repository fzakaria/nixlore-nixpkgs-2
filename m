From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/podman: allow changing the default network
Date: Tue, 16 Aug 2022 09:32:00 +0000
Message-ID: <186919.patch.96a706bf6ba7@nixpkgs.nixlore.dev>
In-Reply-To: <186919@nixpkgs.nixlore.dev>
References: <186919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186919/commits/96a706bf6ba7c7292f2c1e9eddcfdccde537c934
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/virtualisation/podman/default.nix | 26 +++++++++++++------
 1 file changed, 18 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/virtualisation/podman/default.nix b/nixos/modules/virtualisation/podman/default.nix
index ccf30a0ff663..bed33d7d7b35 100644
--- a/nixos/modules/virtualisation/podman/default.nix
+++ b/nixos/modules/virtualisation/podman/default.nix
@@ -29,7 +29,7 @@ let
 
   net-conflist = pkgs.runCommand "87-podman-bridge.conflist"
     {
-      nativeBuildInputs = [ pkgs.jq ];
+      nativeBuildInputs = with pkgs; [ gnused jq ];
       extraPlugins = builtins.toJSON cfg.defaultNetwork.extraPlugins;
       jqScript = ''
         . + { "plugins": (.plugins + $extraPlugins) }
@@ -38,6 +38,7 @@ let
     jq <${cfg.package}/etc/cni/net.d/87-podman-bridge.conflist \
       --argjson extraPlugins "$extraPlugins" \
       "$jqScript" \
+      | sed -e 's/10.88.0/${cfg.defaultNetwork.network}/g' \
       >$out
   '';
 
@@ -119,14 +120,23 @@ in
       '';
     };
 
-    defaultNetwork.extraPlugins = lib.mkOption {
-      type = types.listOf json.type;
-      default = [ ];
-      description = lib.mdDoc ''
-        Extra CNI plugin configurations to add to podman's default network.
-      '';
-    };
+    defaultNetwork = {
+      extraPlugins = lib.mkOption {
+        type = types.listOf json.type;
+        default = [ ];
+        description = lib.mdDoc ''
+          Extra CNI plugin configurations to add to podman's default network.
+        '';
+      };
 
+      network = lib.mkOption {
+        type = types.str;
+        default = "10.88.0";
+        description = lib.mdDoc ''
+          Network segment for podman's default network.
+        '';
+      };
+    };
   };
 
   config = lib.mkIf cfg.enable (lib.mkMerge [
