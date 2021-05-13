From: "David Guibert" <david.guibert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] csvtool: init at 2.4
Date: Thu, 13 May 2021 16:23:45 +0000
Message-ID: <122855.patch.3a74948fe8f6@nixpkgs.nixlore.dev>
In-Reply-To: <122855@nixpkgs.nixlore.dev>
References: <122855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122855/commits/3a74948fe8f6a2fb2222fe7058ea387b8726c888
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/csv/csvtool.nix | 14 ++++++++++++++
 pkgs/development/ocaml-modules/csv/default.nix |  4 ++--
 pkgs/top-level/all-packages.nix                |  2 ++
 pkgs/top-level/ocaml-packages.nix              |  2 ++
 4 files changed, 20 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/ocaml-modules/csv/csvtool.nix

diff --git a/pkgs/development/ocaml-modules/csv/csvtool.nix b/pkgs/development/ocaml-modules/csv/csvtool.nix
new file mode 100644
index 000000000000..ef29b2917964
--- /dev/null
+++ b/pkgs/development/ocaml-modules/csv/csvtool.nix
@@ -0,0 +1,14 @@
+{ lib, buildDunePackage, ocaml, csv, ocaml_lwt, uutf }:
+
+buildDunePackage {
+  pname = "csvtool";
+  inherit (csv) src version meta;
+
+  minimumOCamlVersion = "4.02";
+
+  buildInputs = [ csv ocaml_lwt uutf ];
+
+  useDune2 = true;
+
+  doCheck = lib.versionAtLeast ocaml.version "4.03";
+}
diff --git a/pkgs/development/ocaml-modules/csv/default.nix b/pkgs/development/ocaml-modules/csv/default.nix
index 595624531759..d4c3d72a6d80 100644
--- a/pkgs/development/ocaml-modules/csv/default.nix
+++ b/pkgs/development/ocaml-modules/csv/default.nix
@@ -4,13 +4,13 @@ buildDunePackage rec {
   pname = "csv";
   version = "2.4";
 
-  useDune2 = true;
-
   src = fetchurl {
     url = "https://github.com/Chris00/ocaml-${pname}/releases/download/${version}/csv-${version}.tbz";
     sha256 = "13m9n8mdss6jfbiw7d5bybxn4n85vmg4zw7dc968qrgjfy0w9zhk";
   };
 
+  useDune2 = true;
+
   meta = {
     description = "A pure OCaml library to read and write CSV files";
     license = lib.licenses.lgpl21;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 04626fa74517..bff2716318ee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2296,6 +2296,8 @@ in
 
   csvkit = callPackage ../tools/text/csvkit { };
 
+  inherit (ocamlPackages) csvtool;
+
   csv2latex = callPackage ../tools/misc/csv2latex { };
 
   csvs-to-sqlite = with python3Packages; toPythonApplication csvs-to-sqlite;
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index b58fe1f4294e..4a6b67beb7b0 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -229,6 +229,8 @@ let
 
     csv-lwt = callPackage ../development/ocaml-modules/csv/lwt.nix { };
 
+    csvtool = callPackage ../development/ocaml-modules/csv/csvtool.nix { };
+
     curly = callPackage ../development/ocaml-modules/curly {
       inherit (pkgs) curl;
     };
