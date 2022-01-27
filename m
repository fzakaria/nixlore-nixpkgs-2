From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/nixpkgs: introduce nixpkgs.lib
Date: Thu, 27 Jan 2022 21:08:41 +0000
Message-ID: <157056.patch.546ae92ea379@nixpkgs.nixlore.dev>
In-Reply-To: <157056@nixpkgs.nixlore.dev>
References: <157056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157056/commits/546ae92ea379ba3d957f8dc5d22ded4ca7bd989f
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows overriding the lib passed to the default nixpkgs invocation.
Defaults to the `lib` argument to modules.
---
 nixos/modules/misc/nixpkgs.nix | 26 +++++++++++++++++++++++---
 1 file changed, 23 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
index 7f7417226d17..0390653fc34b 100644
--- a/nixos/modules/misc/nixpkgs.nix
+++ b/nixos/modules/misc/nixpkgs.nix
@@ -94,11 +94,11 @@ let
             };
       in
       import ../../.. ({
-        inherit (cfg) config overlays;
+        inherit (cfg) lib config overlays;
       } // systemArgs)
     else
       import ../../.. {
-        inherit (cfg) config overlays localSystem crossSystem;
+        inherit (cfg) lib config overlays localSystem crossSystem;
       };
 
   finalPkgs = if opt.pkgs.isDefined then cfg.pkgs.appendOverlays cfg.overlays else defaultPkgs;
@@ -117,7 +117,7 @@ in
     pkgs = mkOption {
       defaultText = literalExpression ''
         import "''${nixos}/.." {
-          inherit (cfg) config overlays localSystem crossSystem;
+          inherit (cfg) lib config overlays localSystem crossSystem;
         }
       '';
       type = pkgsType;
@@ -155,6 +155,26 @@ in
       '';
     };
 
+    lib = mkOption {
+      default = lib;
+      defaultText = literalMD "the `lib` argument passed to modules";
+      example = literalExpression ''
+        lib.extend (final: prev: {
+          # Make lib.foo available in package expressions
+          foo = "bar";
+        })
+      '';
+      type = types.unique
+        { message = "`lib` is not suitable for plain attrset merging, as it does not interact well with the `extend` function. Any fixes to `lib` should be applied by invoking `extend` on some original `lib` value."; }
+        (types.lazyAttrsOf types.raw);
+      description = lib.mdDoc ''
+        The library used in nixpkgs. You shouldn't need to set this
+        unless you know what you're doing.
+
+        Ignored when `nixpkgs.pkgs` is set.
+      '';
+    };
+
     config = mkOption {
       default = {};
       example = literalExpression
