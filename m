From: "Erik Arvstedt" <erik.arvstedt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos-container: re-enable `nixpkgs` option
Date: Thu, 24 Sep 2020 14:08:20 +0000
Message-ID: <98655.patch.3d730f612d6e@nixpkgs.nixlore.dev>
In-Reply-To: <98655@nixpkgs.nixlore.dev>
References: <98655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98655/commits/3d730f612d6e82dead55b38ef274d9d6150a094a
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the introduction of option `containers.<name>.pkgs`, the option
`nixpkgs` (including `nixpkgs.pkgs`, `nixpkgs.config`, ...) was always
ignored in container configs.

This option is now honored again if `pkgs == null`.

The default behavior (including its performance benefits by re-using
pkgs) is unchanged.

Also, remove the redundant definition of `baseModules`, which is
identical to the one in `eval-config.nix`.
---
 .../virtualisation/nixos-containers.nix       | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index 8fbb4efd2019..614f0aebd4b0 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -471,13 +471,14 @@ in
               '';
               type = let
                 confPkgs = if config.pkgs == null then pkgs else config.pkgs;
+                evalConfigArgs = optionalAttrs (config.pkgs != null) {
+                  pkgs = confPkgs;
+                  inherit (confPkgs) lib;
+                };
               in lib.mkOptionType {
                 name = "Toplevel NixOS config";
-                merge = loc: defs: (import (confPkgs.path + "/nixos/lib/eval-config.nix") {
+                merge = loc: defs: (import (confPkgs.path + "/nixos/lib/eval-config.nix") ({
                   inherit system;
-                  pkgs = confPkgs;
-                  baseModules = import (confPkgs.path + "/nixos/modules/module-list.nix");
-                  inherit (confPkgs) lib;
                   modules =
                     let
                       extraConfig = {
@@ -500,7 +501,7 @@ in
                       };
                     in [ extraConfig ] ++ (map (x: x.value) defs);
                   prefix = [ "containers" name ];
-                }).config;
+                } // evalConfigArgs)).config;
               };
             };
 
@@ -528,10 +529,12 @@ in
 
             pkgs = mkOption {
               type = types.nullOr types.attrs;
-              default = null;
-              example = literalExample "pkgs";
+              default = pkgs;
+              defaultText = "pkgs";
+              example = literalExample "null";
               description = ''
-                Customise which nixpkgs to use for this container.
+                The nixpkgs to use for the container.
+                When <literal>null</literal>, the pkgs are set by the container <option>config</option>.
               '';
             };
 
