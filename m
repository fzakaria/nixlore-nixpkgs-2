From: "David Arnold" <david.arnold@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] nixos: make eval-config.nix use the official entrypoint
Date: Tue, 14 Mar 2023 03:48:51 +0000
Message-ID: <221109.patch.323f9ffa6e62@nixpkgs.nixlore.dev>
In-Reply-To: <221109@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109/commits/323f9ffa6e62a73d03d4f4320ee9df32c073c1a1
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/eval-config.nix | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/nixos/lib/eval-config.nix b/nixos/lib/eval-config.nix
index a5aedb2c8058..a059b3964210 100644
--- a/nixos/lib/eval-config.nix
+++ b/nixos/lib/eval-config.nix
@@ -38,11 +38,7 @@ let pkgs_ = pkgs;
 in
 
 let
-  evalModulesMinimal = (import ./default.nix {
-    inherit lib;
-    # Implicit use of feature is noted in implementation.
-    featureFlags.minimalModules = { };
-  }).evalModules;
+  inherit (import ./default.nix { inherit lib;}) evalSystemConfiguration;
 
   pkgsModule = rec {
     _file = ./eval-config.nix;
@@ -87,16 +83,23 @@ let
     in
       locatedModules ++ legacyModules;
 
-  noUserModules = evalModulesMinimal ({
+  noUserModules = evalSystemConfiguration ({
     inherit prefix specialArgs;
     modules = baseModules ++ extraModules ++ [ pkgsModule modulesModule ];
   });
 
   # Extra arguments that are useful for constructing a similar configuration.
-  modulesModule = {
+  modulesModule = let
+    # keep `mkForce` and similar available to users,
+    # but override what is set in `evalSystemConfiguration`
+    higherThanDefaultPriority = lib.modules.defaultOverridePriority - 1;
+  in {
     config = {
       _module.args = {
-        inherit noUserModules baseModules extraModules modules;
+        inherit extraModules;
+        noUserModules = lib.mkOverride higherThanDefaultPriority noUserModules;
+        baseModules = lib.mkOverride higherThanDefaultPriority baseModules;
+        modules = lib.mkOverride higherThanDefaultPriority modules;
       };
     };
   };
