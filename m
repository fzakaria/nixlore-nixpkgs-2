From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] ocamlPackages.cohttp: use dune 3
Date: Fri, 13 Jan 2023 13:01:29 +0000
Message-ID: <210527.patch.a5de5ae946fc@nixpkgs.nixlore.dev>
In-Reply-To: <210527@nixpkgs.nixlore.dev>
References: <210527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210527/commits/a5de5ae946fcc0bb65dea4b85d3bd0773095b8c7
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/cohttp/async.nix    | 2 ++
 pkgs/development/ocaml-modules/cohttp/default.nix  | 1 +
 pkgs/development/ocaml-modules/cohttp/lwt-unix.nix | 2 ++
 pkgs/development/ocaml-modules/cohttp/lwt.nix      | 2 ++
 pkgs/development/ocaml-modules/cohttp/mirage.nix   | 2 ++
 5 files changed, 9 insertions(+)

diff --git a/pkgs/development/ocaml-modules/cohttp/async.nix b/pkgs/development/ocaml-modules/cohttp/async.nix
index dc980ce4ab2a..3e6ac4ae2d96 100644
--- a/pkgs/development/ocaml-modules/cohttp/async.nix
+++ b/pkgs/development/ocaml-modules/cohttp/async.nix
@@ -28,6 +28,8 @@ buildDunePackage {
     src
     ;
 
+  duneVersion = "3";
+
   buildInputs = [ ppx_sexp_conv ];
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/cohttp/default.nix b/pkgs/development/ocaml-modules/cohttp/default.nix
index 597d4107fceb..fcbed191ad6f 100644
--- a/pkgs/development/ocaml-modules/cohttp/default.nix
+++ b/pkgs/development/ocaml-modules/cohttp/default.nix
@@ -9,6 +9,7 @@ buildDunePackage rec {
   version = "5.0.0";
 
   minimalOCamlVersion = "4.08";
+  duneVersion = "3";
 
   src = fetchurl {
     url = "https://github.com/mirage/ocaml-cohttp/releases/download/v${version}/cohttp-${version}.tbz";
diff --git a/pkgs/development/ocaml-modules/cohttp/lwt-unix.nix b/pkgs/development/ocaml-modules/cohttp/lwt-unix.nix
index 2886cac1c7b1..3a5d5ff529d0 100644
--- a/pkgs/development/ocaml-modules/cohttp/lwt-unix.nix
+++ b/pkgs/development/ocaml-modules/cohttp/lwt-unix.nix
@@ -9,6 +9,8 @@ buildDunePackage {
   pname = "cohttp-lwt-unix";
   inherit (cohttp-lwt) version src;
 
+  duneVersion = "3";
+
   buildInputs = [ cmdliner ppx_sexp_conv ];
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/cohttp/lwt.nix b/pkgs/development/ocaml-modules/cohttp/lwt.nix
index 74fcfcbd4988..42e1d3808639 100644
--- a/pkgs/development/ocaml-modules/cohttp/lwt.nix
+++ b/pkgs/development/ocaml-modules/cohttp/lwt.nix
@@ -7,6 +7,8 @@ buildDunePackage {
     src
     ;
 
+  duneVersion = "3";
+
   buildInputs = [ ppx_sexp_conv ];
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/cohttp/mirage.nix b/pkgs/development/ocaml-modules/cohttp/mirage.nix
index 048202ccdbce..3b1c82194973 100644
--- a/pkgs/development/ocaml-modules/cohttp/mirage.nix
+++ b/pkgs/development/ocaml-modules/cohttp/mirage.nix
@@ -10,6 +10,8 @@ buildDunePackage {
 
   inherit (cohttp) version src;
 
+  duneVersion = "3";
+
   nativeBuildInputs = [ ppx_sexp_conv ];
 
   propagatedBuildInputs = [
