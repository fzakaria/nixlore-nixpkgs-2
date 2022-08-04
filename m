From: "Timothy DeHerrera" <tim@nrdxp.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos.sway: add a package option
Date: Thu, 04 Aug 2022 21:52:25 +0000
Message-ID: <185157.patch.22763b28dc42@nixpkgs.nixlore.dev>
In-Reply-To: <185157@nixpkgs.nixlore.dev>
References: <185157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185157/commits/22763b28dc42083fc8580244ba1cbc0aa3840af6
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/sway.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/sway.nix b/nixos/modules/programs/sway.nix
index decae1b4d2da..1f5c9ed59993 100644
--- a/nixos/modules/programs/sway.nix
+++ b/nixos/modules/programs/sway.nix
@@ -26,7 +26,7 @@ let
     };
   };
 
-  swayPackage = pkgs.sway.override {
+  swayPackage = cfg.package.override {
     extraSessionCommands = cfg.extraSessionCommands;
     extraOptions = cfg.extraOptions;
     withBaseWrapper = cfg.wrapperFeatures.base;
@@ -42,6 +42,15 @@ in {
       <link xlink:href="https://github.com/swaywm/sway/wiki" /> and
       "man 5 sway" for more information'';
 
+    package = mkOption {
+      type = types.package;
+      defaultText = literalExpression "pkgs.sway";
+      default = pkgs.sway;
+      description = lib.mdDoc ''
+        Package to use for Sway.
+      '';
+    };
+
     wrapperFeatures = mkOption {
       type = wrapperOptions;
       default = { };
