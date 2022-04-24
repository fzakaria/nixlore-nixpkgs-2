From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] ocamlPackages.stdune: don't be incompatible with our version of csexp
Date: Sun, 24 Apr 2022 21:14:23 +0000
Message-ID: <170142.patch.43dc4612b034@nixpkgs.nixlore.dev>
In-Reply-To: <170142@nixpkgs.nixlore.dev>
References: <170142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170142/commits/43dc4612b034fb8d6a021f17bc402d9c03ad5680
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream does that as well:
https://github.com/anmonteiro/nix-overlays/blob/8bc4e7e5f4d7579d5875ec1c11f5f20bb632b1fc/ocaml/dune/stdune.nix#L11

needed for ocaml-lsp
---
 pkgs/development/ocaml-modules/stdune/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/stdune/default.nix b/pkgs/development/ocaml-modules/stdune/default.nix
index fd1e4f987b40..5e0b798772de 100644
--- a/pkgs/development/ocaml-modules/stdune/default.nix
+++ b/pkgs/development/ocaml-modules/stdune/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildDunePackage, dune_3, dyn, ordering }:
+{ lib, buildDunePackage, dune_3, dyn, ordering, csexp }:
 
 buildDunePackage {
   pname = "stdune";
@@ -7,7 +7,11 @@ buildDunePackage {
 
   dontAddPrefix = true;
 
-  propagatedBuildInputs = [ dyn ordering ];
+  propagatedBuildInputs = [ dyn ordering csexp ];
+
+  preBuild = ''
+    rm -r vendor/csexp
+  '';
 
   meta = dune_3.meta // {
     description = "Dune's unstable standard library";
