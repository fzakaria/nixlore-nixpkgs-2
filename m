From: "Daniel Olsen" <daniel.olsen99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] Use pkgs-lib formats
Date: Fri, 24 Jul 2020 16:25:58 +0000
Message-ID: <93777.patch.2b5ffca33776@nixpkgs.nixlore.dev>
In-Reply-To: <93777@nixpkgs.nixlore.dev>
References: <93777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93777/commits/2b5ffca3377616b9a1b37aa199c05aa479302945
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/matrix-corporal.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/misc/matrix-corporal.nix b/nixos/modules/services/misc/matrix-corporal.nix
index a9a83ffd1d81..e9b2178e3023 100644
--- a/nixos/modules/services/misc/matrix-corporal.nix
+++ b/nixos/modules/services/misc/matrix-corporal.nix
@@ -1,10 +1,8 @@
 { lib, pkgs, config, ... }:
 let
   cfg = config.services.matrix-corporal;
-  matrix-corporal-config = pkgs.writeTextFile {
-    name = "matrix-corporal-config.json";
-    text = lib.generators.toJSON {} cfg.settings;
-  };
+  format = pkgs.formats.json {};
+  matrix-corporal-config = format.generate "matrix-corporal-config.json" cfg.settings;
 in
 {
   options.services.matrix-corporal = {
@@ -18,7 +16,7 @@ in
     settings = lib.mkOption {
       default = {};
       type = lib.types.submodule {
-        config._module.fallbackType = with lib.types; attrsOf (oneOf [ str int bool ]);
+        config._module.fallbackType = format.type;
 
         options.Matrix.HomeserverDomainName = lib.mkOption {
           type = lib.types.str;
