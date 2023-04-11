From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/21] ocamlPackages.faraday: use Dune 3
Date: Tue, 11 Apr 2023 05:00:32 +0000
Message-ID: <225681.patch.248265cdc34c@nixpkgs.nixlore.dev>
In-Reply-To: <225681@nixpkgs.nixlore.dev>
References: <225681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225681/commits/248265cdc34c9d3aa6c009e3bfc012c9b2aea412
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/faraday/async.nix    | 1 +
 pkgs/development/ocaml-modules/faraday/default.nix  | 1 +
 pkgs/development/ocaml-modules/faraday/lwt-unix.nix | 1 +
 pkgs/development/ocaml-modules/faraday/lwt.nix      | 1 +
 4 files changed, 4 insertions(+)

diff --git a/pkgs/development/ocaml-modules/faraday/async.nix b/pkgs/development/ocaml-modules/faraday/async.nix
index f24866a815c1..18d1b76f043f 100644
--- a/pkgs/development/ocaml-modules/faraday/async.nix
+++ b/pkgs/development/ocaml-modules/faraday/async.nix
@@ -5,6 +5,7 @@ buildDunePackage rec {
   inherit (faraday) version src;
 
   minimalOCamlVersion = "4.08";
+  duneVersion = "3";
 
   propagatedBuildInputs = [ faraday core_unix async ];
 
diff --git a/pkgs/development/ocaml-modules/faraday/default.nix b/pkgs/development/ocaml-modules/faraday/default.nix
index 0dcfd5ec02de..38ef4bb475a6 100644
--- a/pkgs/development/ocaml-modules/faraday/default.nix
+++ b/pkgs/development/ocaml-modules/faraday/default.nix
@@ -5,6 +5,7 @@ buildDunePackage rec {
   version = "0.8.2";
 
   minimalOCamlVersion = "4.08";
+  duneVersion = "3";
 
   src = fetchFromGitHub {
     owner = "inhabitedtype";
diff --git a/pkgs/development/ocaml-modules/faraday/lwt-unix.nix b/pkgs/development/ocaml-modules/faraday/lwt-unix.nix
index a184011e9137..1919de47169d 100644
--- a/pkgs/development/ocaml-modules/faraday/lwt-unix.nix
+++ b/pkgs/development/ocaml-modules/faraday/lwt-unix.nix
@@ -3,6 +3,7 @@
 buildDunePackage rec {
   pname = "faraday-lwt-unix";
   inherit (faraday) version src;
+  duneVersion = "3";
 
   propagatedBuildInputs = [ lwt faraday-lwt ];
 
diff --git a/pkgs/development/ocaml-modules/faraday/lwt.nix b/pkgs/development/ocaml-modules/faraday/lwt.nix
index 2db306254f3f..011074f2fba1 100644
--- a/pkgs/development/ocaml-modules/faraday/lwt.nix
+++ b/pkgs/development/ocaml-modules/faraday/lwt.nix
@@ -5,6 +5,7 @@ buildDunePackage rec {
   inherit (faraday) version src;
 
   propagatedBuildInputs = [ faraday lwt ];
+  duneVersion = "3";
 
   meta = faraday.meta // {
     description = "Lwt support for Faraday";
