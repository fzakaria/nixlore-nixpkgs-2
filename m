From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] ocamlPackages.graphql: use dune 3
Date: Mon, 09 Jan 2023 09:39:44 +0000
Message-ID: <209853.patch.029a3a2a7f79@nixpkgs.nixlore.dev>
In-Reply-To: <209853@nixpkgs.nixlore.dev>
References: <209853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209853/commits/029a3a2a7f79e5853aa28d9b74d122aea0f96435
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/graphql/cohttp.nix  | 2 +-
 pkgs/development/ocaml-modules/graphql/default.nix | 2 ++
 pkgs/development/ocaml-modules/graphql/lwt.nix     | 2 ++
 pkgs/development/ocaml-modules/graphql/parser.nix  | 1 +
 4 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/graphql/cohttp.nix b/pkgs/development/ocaml-modules/graphql/cohttp.nix
index 09f4757041af..c96b762189d6 100644
--- a/pkgs/development/ocaml-modules/graphql/cohttp.nix
+++ b/pkgs/development/ocaml-modules/graphql/cohttp.nix
@@ -8,7 +8,7 @@ buildDunePackage rec {
 
   inherit (graphql) version src;
 
-  useDune2 = true;
+  duneVersion = "3";
 
   nativeBuildInputs = [ ocaml-crunch ];
   propagatedBuildInputs = [ astring cohttp digestif graphql ocplib-endian ];
diff --git a/pkgs/development/ocaml-modules/graphql/default.nix b/pkgs/development/ocaml-modules/graphql/default.nix
index 5bf61789e83a..679d89f44b10 100644
--- a/pkgs/development/ocaml-modules/graphql/default.nix
+++ b/pkgs/development/ocaml-modules/graphql/default.nix
@@ -5,6 +5,8 @@ buildDunePackage rec {
 
   inherit (graphql_parser) version src;
 
+  duneVersion = "3";
+
   propagatedBuildInputs = [ graphql_parser rresult yojson ];
 
   checkInputs = [ alcotest ];
diff --git a/pkgs/development/ocaml-modules/graphql/lwt.nix b/pkgs/development/ocaml-modules/graphql/lwt.nix
index 8fd6abfb8fb4..cbdcba64abb4 100644
--- a/pkgs/development/ocaml-modules/graphql/lwt.nix
+++ b/pkgs/development/ocaml-modules/graphql/lwt.nix
@@ -5,6 +5,8 @@ buildDunePackage rec {
 
   inherit (graphql) version src;
 
+  duneVersion = "3";
+
   propagatedBuildInputs = [ graphql ocaml_lwt ];
 
   checkInputs = [ alcotest ];
diff --git a/pkgs/development/ocaml-modules/graphql/parser.nix b/pkgs/development/ocaml-modules/graphql/parser.nix
index ce953a68b3c2..4042e65772bc 100644
--- a/pkgs/development/ocaml-modules/graphql/parser.nix
+++ b/pkgs/development/ocaml-modules/graphql/parser.nix
@@ -5,6 +5,7 @@ buildDunePackage rec {
   version = "0.14.0";
 
   minimalOCamlVersion = "4.08";
+  duneVersion = "3";
 
   src = fetchurl {
     url = "https://github.com/andreas/ocaml-graphql-server/releases/download/${version}/graphql-${version}.tbz";
