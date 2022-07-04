From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/57] nixos/testing/network.nix: Add NixOS module to baseModules
Date: Mon, 04 Jul 2022 02:13:24 +0000
Message-ID: <180071.patch.5f8d158b6107@nixpkgs.nixlore.dev>
In-Reply-To: <180071@nixpkgs.nixlore.dev>
References: <180071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180071/commits/5f8d158b6107b29035693feba42b0fb73ad31652
X-GitHub-Login: andrew-hoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing/network.nix | 2 +-
 nixos/lib/testing/nodes.nix   | 9 +++++++++
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/testing/network.nix b/nixos/lib/testing/network.nix
index 4c00a0ba45d3..34f4d20b83b9 100644
--- a/nixos/lib/testing/network.nix
+++ b/nixos/lib/testing/network.nix
@@ -111,6 +111,6 @@ let
 in
 {
   config = {
-    defaults = { imports = [ networkModule nodeNumberModule ]; };
+    extraBaseModules = { imports = [ networkModule nodeNumberModule ]; };
   };
 }
diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
index a83c2a52d3ac..128a52549139 100644
--- a/nixos/lib/testing/nodes.nix
+++ b/nixos/lib/testing/nodes.nix
@@ -22,6 +22,7 @@ let
               # when the test framework is used by Nixpkgs NixOS tests.
               nixpkgs.config.allowAliases = false;
             })
+          config.extraBaseModules
         ] ++ optional config.minimal ../../modules/testing/minimal-kernel.nix;
     };
 
@@ -49,6 +50,14 @@ in
       default = { };
     };
 
+    extraBaseModules = mkOption {
+      description = ''
+        NixOS configuration that is applied to all {option}`nodes` and can not be undone with [`specialisation.<name>.inheritParentConfig`](https://search.nixos.org/options?show=specialisation.%3Cname%3E.inheritParentConfig&from=0&size=50&sort=relevance&type=packages&query=specialisation).
+      '';
+      type = types.deferredModule;
+      default = { };
+    };
+
     node.specialArgs = mkOption {
       type = types.lazyAttrsOf types.raw;
       default = { };
