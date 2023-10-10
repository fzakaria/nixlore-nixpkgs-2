From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/eval-config.nix: Rename let withExtraArgs -> withExtraAttrs
Date: Tue, 10 Oct 2023 11:27:46 +0000
Message-ID: <260195.patch.1c0427862e47@nixpkgs.nixlore.dev>
In-Reply-To: <260195@nixpkgs.nixlore.dev>
References: <260195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260195/commits/1c0427862e47ecce41a2c169eec251570d170fd3
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Presumably it only used to add `extraArgs`, but it also adds other
attributes now.
---
 nixos/lib/eval-config.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/lib/eval-config.nix b/nixos/lib/eval-config.nix
index c00ba1bdc04e..0b151cbd85ca 100644
--- a/nixos/lib/eval-config.nix
+++ b/nixos/lib/eval-config.nix
@@ -107,10 +107,10 @@ let
 
   nixosWithUserModules = noUserModules.extendModules { modules = allUserModules; };
 
-  withExtraArgs = nixosSystem: nixosSystem // {
+  withExtraAttrs = nixosSystem: nixosSystem // {
     inherit extraArgs;
     inherit (nixosSystem._module.args) pkgs;
-    extendModules = args: withExtraArgs (nixosSystem.extendModules args);
+    extendModules = args: withExtraAttrs (nixosSystem.extendModules args);
   };
 in
-withWarnings (withExtraArgs nixosWithUserModules)
+withWarnings (withExtraAttrs nixosWithUserModules)
