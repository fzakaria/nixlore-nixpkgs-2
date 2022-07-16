From: "Sivizius" <sivizius@sivizius.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/cri-o: using options
Date: Sat, 16 Jul 2022 12:02:05 +0000
Message-ID: <181722.patch.04af688387e2@nixpkgs.nixlore.dev>
In-Reply-To: <181722@nixpkgs.nixlore.dev>
References: <181722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181722/commits/04af688387e25c57f080c425d7d15932bed80b4a
X-GitHub-Login: sivizius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assuming this was the initial intention, variable opt as alias of the options defined in this module added.
---
 nixos/modules/virtualisation/cri-o.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/cri-o.nix b/nixos/modules/virtualisation/cri-o.nix
index b5d6c8102268..838bbdad231a 100644
--- a/nixos/modules/virtualisation/cri-o.nix
+++ b/nixos/modules/virtualisation/cri-o.nix
@@ -1,8 +1,9 @@
-{ config, lib, pkgs, utils, ... }:
+{ config, lib, options, pkgs, utils, ... }:
 
 with lib;
 let
   cfg = config.virtualisation.cri-o;
+  opt = options.virtualisation.cri-o;
 
   crioPackage = (pkgs.cri-o.override { inherit (cfg) extraPackages; });
 
@@ -73,7 +74,7 @@ in
       default = crioPackage;
       defaultText = literalDocBook ''
         <literal>pkgs.cri-o</literal> built with
-        <literal>config.virtualisation.cri-o.extraPackages</literal>.
+        <literal>config.${opt.extraPackages}</literal>.
       '';
       internal = true;
       description = ''
