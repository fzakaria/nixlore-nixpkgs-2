From: "LiGoldragon" <LiGoldragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] (drafted (flake.nix outputs.flakeModule))
Date: Mon, 20 Mar 2023 09:01:42 +0000
Message-ID: <222155.patch.70978650702c@nixpkgs.nixlore.dev>
In-Reply-To: <222155@nixpkgs.nixlore.dev>
References: <222155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222155/commits/70978650702c37f320a276ec4f0278efb262feae
X-GitHub-Login: LiGoldragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.nix | 58 +++++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)

diff --git a/flake.nix b/flake.nix
index f9442d8ea2d2..cfb52b109210 100644
--- a/flake.nix
+++ b/flake.nix
@@ -58,5 +58,63 @@
       nixosModules = {
         notDetected = ./nixos/modules/installer/scan/not-detected.nix;
       };
+
+      flakeModule = { config, system, ... }:
+        let
+          inherit (lib) mkOption types;
+          nixpkgsOverlaySubmodule = lib.types.mkOptionType {
+            name = "nixpkgsOverlay";
+            description = "A nixpkgs overlay function";
+            descriptionClass = "noun";
+            # NOTE: This check is not exhaustive, as there is no way
+            # to check that the function takes two arguments, and
+            # returns an attrset.
+            check = lib.isFunction;
+            merge = _loc: defs:
+              let
+                logWarning =
+                  if builtins.length defs > 1
+                  then builtins.trace "WARNING[nixpkgs.flakeModule]: Multiple overlays are applied in arbitrary order." null
+                  else null;
+                overlays =
+                  map (x: x.value)
+                    (builtins.seq
+                      logWarning
+                      defs);
+              in
+              lib.composeManyExtensions overlays;
+          };
+          nixpkgsSubmodule = with types; submodule {
+            options = {
+              overlays = mkOption {
+                type = listOf nixpkgsOverlaySubmodule;
+                description = "Nixpkgs overlay";
+                default = self: super: { };
+                defaultText = lib.literalExpression "self: super: { }";
+              };
+            };
+          };
+
+        in
+        {
+          options = {
+            nixpkgs = lib.mkOption {
+              type = nixpkgsSubmodule;
+              description = ''
+                Configuration of nixpkgs
+              '';
+              default.overlays = [ ];
+            };
+          };
+
+          config = {
+            perSystem = { lib, ... }: {
+              config = {
+                _module.args.pkgs = import ./.
+                  { inherit system; inherit (config.nixpkgs) overlays; };
+              };
+            };
+          };
+        };
     };
 }
