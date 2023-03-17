From: =?utf-8?q?Karel_Ko=C4=8D=C3=AD?= <cynerd@email.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lib/eval-config: add buildPlatform attribute set
Date: Fri, 17 Mar 2023 10:04:08 +0000
Message-ID: <221624.patch.f16300fa5901@nixpkgs.nixlore.dev>
In-Reply-To: <221624@nixpkgs.nixlore.dev>
References: <221624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221624/commits/f16300fa590132dffd36a73a17636cf4efde5062
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new buildPlatform attribute set provides easy access to the cross
compilation of NixOS. Platforms included in this attribute set are those
exposed by Flakes.

The implementation supports both usage of nixpkgs.*Platform as well as
nixpkgs.*System.
---
 nixos/lib/eval-config.nix | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/eval-config.nix b/nixos/lib/eval-config.nix
index 1e086271e523..67b2edf6a8ef 100644
--- a/nixos/lib/eval-config.nix
+++ b/nixos/lib/eval-config.nix
@@ -103,8 +103,26 @@ let
 
   nixosWithUserModules = noUserModules.extendModules { modules = allUserModules; };
 
+  nixosWithBuildPlatform = buildSystem: let
+    buildModule =
+      if nixosWithUserModules.options.nixpkgs.hostPlatform.isDefined
+      then {
+        nixpkgs.buildPlatform.system = buildSystem;
+      }
+      else {
+        nixpkgs.localSystem = lib.systems.elaborate buildSystem;
+        nixpkgs.crossSystem = nixosWithUserModules.config.nixpkgs.localSystem;
+      };
+    nixos = noUserModules.extendModules {
+      modules = allUserModules ++ [ buildModule ];
+    };
+  in nixos // {
+    inherit (nixos._module.args) pkgs;
+  };
+  buildPlatform = lib.genAttrs lib.systems.flakeExposed nixosWithBuildPlatform;
+
 in
 withWarnings nixosWithUserModules // {
-  inherit extraArgs;
+  inherit extraArgs buildPlatform;
   inherit (nixosWithUserModules._module.args) pkgs;
 }
