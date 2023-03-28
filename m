From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.dune-configurator: revert last commit
Date: Tue, 28 Mar 2023 15:38:16 +0000
Message-ID: <223589.patch.445760731092@nixpkgs.nixlore.dev>
In-Reply-To: <223589@nixpkgs.nixlore.dev>
References: <223589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223589/commits/445760731092ffa38d03eb9668b17251cf2b7b22
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/dune-configurator/default.nix    | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/ocaml-modules/dune-configurator/default.nix b/pkgs/development/ocaml-modules/dune-configurator/default.nix
index 862e0d01d598..cdb1e3fc2005 100644
--- a/pkgs/development/ocaml-modules/dune-configurator/default.nix
+++ b/pkgs/development/ocaml-modules/dune-configurator/default.nix
@@ -1,21 +1,17 @@
-{ lib, buildDunePackage, dune_3, csexp }:
+{ lib, buildDunePackage, dune_2, csexp, result }:
 
 buildDunePackage rec {
   pname = "dune-configurator";
 
-  inherit (dune_3) src version;
+  inherit (dune_2) src version patches;
 
-  # This fixes finding csexp
-  postPatch = ''
-    rm -rf ./vendor
-  '';
+  duneVersion = "2";
 
-  minimumOCamlVersion = "4.04";
+  minimalOCamlVersion = "4.03";
 
-  duneVersion = "3";
   dontAddPrefix = true;
 
-  propagatedBuildInputs = [ csexp ];
+  propagatedBuildInputs = [ csexp result ];
 
   meta = with lib; {
     description = "Helper library for gathering system configuration";
