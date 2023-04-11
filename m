From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/21] ocamlPackages.duff: use Dune 3
Date: Tue, 11 Apr 2023 05:00:38 +0000
Message-ID: <225681.patch.7bbbb27a83ec@nixpkgs.nixlore.dev>
In-Reply-To: <225681@nixpkgs.nixlore.dev>
References: <225681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225681/commits/7bbbb27a83ec26d1cf1c05ad2497a130f5df1e04
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/duff/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/duff/default.nix b/pkgs/development/ocaml-modules/duff/default.nix
index 583949cf1da4..99261a5b324e 100644
--- a/pkgs/development/ocaml-modules/duff/default.nix
+++ b/pkgs/development/ocaml-modules/duff/default.nix
@@ -1,7 +1,6 @@
 { lib
 , fetchurl
 , buildDunePackage
-, ocaml
 , fmt
 , alcotest
 , hxd
@@ -13,6 +12,9 @@ buildDunePackage rec {
   pname = "duff";
   version = "0.5";
 
+  minimalOCamlVersion = "4.08";
+  duneVersion = "3";
+
   src = fetchurl {
     url = "https://github.com/mirage/duff/releases/download/v${version}/duff-${version}.tbz";
     sha256 = "sha256-0eqpfPWNOHYjkcjXRnZUTUFF0/L9E+TNoOqKCETN5hI=";
@@ -20,7 +22,7 @@ buildDunePackage rec {
 
   propagatedBuildInputs = [ fmt ];
 
-  doCheck = lib.versionAtLeast ocaml.version "4.08";
+  doCheck = true;
   checkInputs = [
     alcotest
     crowbar
