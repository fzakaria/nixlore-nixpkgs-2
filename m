From: =?utf-8?q?Anselm_Sch=C3=BCler?= <mail@anselmschueler.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/options: Add mkPackageOption
Date: Wed, 19 Jan 2022 16:15:35 +0000
Message-ID: <155669.patch.fdf7ede34431@nixpkgs.nixlore.dev>
In-Reply-To: <155669@nixpkgs.nixlore.dev>
References: <155669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155669/commits/fdf7ede344318318f82594b0d8a7012667eba1ea
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a squashed commit. These are the original commit messages:

lib/options: Add mkPackageOption

lib/options: Add missing semicolon

lib/options.nix: Make mkPackageOption more complicated

lib/options: Fix indent. & spacing

lib/options.nix: Remove example and align comment

lib/options: ravenous overuse of arguments

lib/options: Format better

lib/options: Add default examplePath decl

lib/options: Make better mkPackageOption function

lib/options: Remove trailing whitespace

lib/options: Improve mkPackageOptions

lib/options: Remove pkgs prefixing
Co-authored-by: pennae <82953136+pennae@users.noreply.github.com>

lib/options: Slim down mkPackageOption further

lib/options: mkPackageOption: Add "pkgs." to example

lib/options: mkPackageOption: Make name & pkgs single arguments

lib/options: mkPackageOption: Swap name & pkgs

lib/options: Remove unnecessary import
Co-authored-by: pennae <82953136+pennae@users.noreply.github.com>
---
 lib/options.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/lib/options.nix b/lib/options.nix
index 53001a3113f9..b3a011168c3b 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -26,6 +26,7 @@ let
     take
     ;
   inherit (lib.attrsets)
+    attrByPath
     optionalAttrs
     ;
   inherit (lib.strings)
@@ -99,6 +100,24 @@ rec {
     type = lib.types.bool;
   };
 
+  /* Creaties an Option attribute set for an option that specifies the
+     package a module should use.
+
+     The argument default is an attribute set path in pkgs.
+  */
+  mkPackageOption = pkgs: name:
+    { default ? [ name ], example ? null }:
+    let default' = if !isList default then [ default ] else default;
+    in mkOption {
+      type = lib.types.package;
+      description = "The ${name} package to use.";
+      default = attrByPath default'
+        (throw "${concatStringsSep "." default'} cannot be found in pkgs") pkgs;
+      defaultText = literalExpression ("pkgs." + concatStringsSep "." default');
+      ${if example != null then "example" else null} = literalExpression
+        (if isList example then "pkgs." + concatStringsSep "." example else example);
+    };
+
   /* This option accepts anything, but it does not produce any result.
 
      This is useful for sharing a module across different module sets
