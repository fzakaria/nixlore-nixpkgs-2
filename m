From: "Sivizius" <sivizius@sivizius.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/cri-o: Removed defaultText entirely
Date: Sat, 16 Jul 2022 12:02:06 +0000
Message-ID: <181722.patch.515693ee66e4@nixpkgs.nixlore.dev>
In-Reply-To: <181722@nixpkgs.nixlore.dev>
References: <181722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181722/commits/515693ee66e4dd5077e7807771580c6b986b9570
X-GitHub-Login: sivizius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed, because for an internal option, this is not necessary at all.
---
 nixos/modules/virtualisation/cri-o.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/nixos/modules/virtualisation/cri-o.nix b/nixos/modules/virtualisation/cri-o.nix
index 838bbdad231a..38766113f391 100644
--- a/nixos/modules/virtualisation/cri-o.nix
+++ b/nixos/modules/virtualisation/cri-o.nix
@@ -1,9 +1,8 @@
-{ config, lib, options, pkgs, utils, ... }:
+{ config, lib, pkgs, utils, ... }:
 
 with lib;
 let
   cfg = config.virtualisation.cri-o;
-  opt = options.virtualisation.cri-o;
 
   crioPackage = (pkgs.cri-o.override { inherit (cfg) extraPackages; });
 
@@ -72,10 +71,6 @@ in
     package = mkOption {
       type = types.package;
       default = crioPackage;
-      defaultText = literalDocBook ''
-        <literal>pkgs.cri-o</literal> built with
-        <literal>config.${opt.extraPackages}</literal>.
-      '';
       internal = true;
       description = ''
         The final CRI-O package (including extra packages).
