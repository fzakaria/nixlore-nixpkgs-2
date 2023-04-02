From: "Ian McFarlane" <i.mcfarlane2002@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] emptty: avoid referencing pkgs in default value
Date: Sun, 02 Apr 2023 15:56:59 +0000
Message-ID: <224378.patch.5415e9c96675@nixpkgs.nixlore.dev>
In-Reply-To: <224378@nixpkgs.nixlore.dev>
References: <224378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224378/commits/5415e9c96675237b49ce03c2e660e8d643200342
X-GitHub-Login: the-argus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/display-managers/emptty.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/display-managers/emptty.nix b/nixos/modules/services/display-managers/emptty.nix
index 104274b68e30..5539894d44d8 100644
--- a/nixos/modules/services/display-managers/emptty.nix
+++ b/nixos/modules/services/display-managers/emptty.nix
@@ -3,6 +3,7 @@ let
   inherit (lib) mkIf mkOption mkEnableOption types mkDefault;
   inherit (builtins) mapAttrs;
   inherit (lib.strings) optionalString;
+  inherit (pkgs) emptty;
   cfg = config.services.xserver.displayManager.emptty;
 
   defaultConfig = {
@@ -86,7 +87,8 @@ in
 
       package = mkOption {
         type = types.package;
-        default = pkgs.emptty;
+        default = emptty;
+        defaultText = lib.mdDoc "pkgs.emptty";
         description = lib.mdDoc "Derivation to use for emptty.";
       };
 
