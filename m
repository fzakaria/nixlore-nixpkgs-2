From: "Ian McFarlane" <i.mcfarlane2002@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] emptty: use literalExpression for defaultText
Date: Sun, 02 Apr 2023 15:57:01 +0000
Message-ID: <224378.patch.3dcb70c14f35@nixpkgs.nixlore.dev>
In-Reply-To: <224378@nixpkgs.nixlore.dev>
References: <224378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224378/commits/3dcb70c14f35c7f4ea1dbdced175444c2030bfe9
X-GitHub-Login: the-argus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/display-managers/emptty.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/display-managers/emptty.nix b/nixos/modules/services/display-managers/emptty.nix
index 7f6b15372ffa..0f4a1c05c281 100644
--- a/nixos/modules/services/display-managers/emptty.nix
+++ b/nixos/modules/services/display-managers/emptty.nix
@@ -1,6 +1,6 @@
 { config, lib, pkgs, ... }:
 let
-  inherit (lib) mkIf mkOption mkEnableOption types mkDefault;
+  inherit (lib) mkIf mkOption mkEnableOption types mkDefault literalExpression;
   inherit (builtins) mapAttrs;
   inherit (lib.strings) optionalString;
   inherit (pkgs) emptty;
@@ -86,7 +86,7 @@ in
       package = mkOption {
         type = types.package;
         default = emptty;
-        defaultText = lib.mdDoc "pkgs.emptty";
+        defaultText = literalExpression "pkgs.emptty";
         description = lib.mdDoc "Derivation to use for emptty.";
       };
 
