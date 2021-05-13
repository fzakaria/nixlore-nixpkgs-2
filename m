From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] csvtool: refactoring
Date: Thu, 13 May 2021 16:23:46 +0000
Message-ID: <122855.patch.5bf438ebacfd@nixpkgs.nixlore.dev>
In-Reply-To: <122855@nixpkgs.nixlore.dev>
References: <122855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122855/commits/5bf438ebacfd5d6449ee06a135b1c0486e50952a
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/csv/csvtool.nix | 16 +++++++++-------
 pkgs/top-level/all-packages.nix                |  2 +-
 pkgs/top-level/ocaml-packages.nix              |  2 --
 3 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/ocaml-modules/csv/csvtool.nix b/pkgs/development/ocaml-modules/csv/csvtool.nix
index ef29b2917964..12c0dfa160e6 100644
--- a/pkgs/development/ocaml-modules/csv/csvtool.nix
+++ b/pkgs/development/ocaml-modules/csv/csvtool.nix
@@ -1,14 +1,16 @@
-{ lib, buildDunePackage, ocaml, csv, ocaml_lwt, uutf }:
+{ lib, ocamlPackages }:
+
+let inherit (ocamlPackages) buildDunePackage csv uutf; in
 
 buildDunePackage {
   pname = "csvtool";
-  inherit (csv) src version meta;
-
-  minimumOCamlVersion = "4.02";
+  inherit (csv) src version useDune2;
 
-  buildInputs = [ csv ocaml_lwt uutf ];
+  buildInputs = [ csv uutf ];
 
-  useDune2 = true;
+  doCheck = true;
 
-  doCheck = lib.versionAtLeast ocaml.version "4.03";
+  meta = csv.meta // {
+    description = "Command line tool for handling CSV files";
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bff2716318ee..a15783e6892f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2296,7 +2296,7 @@ in
 
   csvkit = callPackage ../tools/text/csvkit { };
 
-  inherit (ocamlPackages) csvtool;
+  csvtool = callPackage ../development/ocaml-modules/csv/csvtool.nix { };
 
   csv2latex = callPackage ../tools/misc/csv2latex { };
 
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 4a6b67beb7b0..b58fe1f4294e 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -229,8 +229,6 @@ let
 
     csv-lwt = callPackage ../development/ocaml-modules/csv/lwt.nix { };
 
-    csvtool = callPackage ../development/ocaml-modules/csv/csvtool.nix { };
-
     curly = callPackage ../development/ocaml-modules/curly {
       inherit (pkgs) curl;
     };
