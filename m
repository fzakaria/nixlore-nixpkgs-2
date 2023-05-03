From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ocamlPackages.result: pin Dune to version 1 for OCaml < 4.08
Date: Wed, 03 May 2023 20:19:22 +0000
Message-ID: <229740.patch.5d5089297ead@nixpkgs.nixlore.dev>
In-Reply-To: <229740@nixpkgs.nixlore.dev>
References: <229740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229740/commits/5d5089297eadba0609854e374c5ed6627929036f
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ocaml-result/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocaml-result/default.nix b/pkgs/development/ocaml-modules/ocaml-result/default.nix
index 2fda6f1440be..15e8f96a4846 100644
--- a/pkgs/development/ocaml-modules/ocaml-result/default.nix
+++ b/pkgs/development/ocaml-modules/ocaml-result/default.nix
@@ -1,11 +1,9 @@
 { lib, buildDunePackage, fetchurl, ocaml }:
 
-buildDunePackage rec {
+buildDunePackage (rec {
   pname = "result";
   version = "1.5";
 
-  useDune2 = lib.versionAtLeast ocaml.version "4.08";
-
   src = fetchurl {
     url = "https://github.com/janestreet/result/releases/download/${version}/result-${version}.tbz";
     sha256 = "0cpfp35fdwnv3p30a06wd0py3805qxmq3jmcynjc3x2qhlimwfkw";
@@ -21,4 +19,6 @@ buildDunePackage rec {
     '';
     license = lib.licenses.bsd3;
   };
-}
+} // lib.optionalAttrs (!lib.versionAtLeast ocaml.version "4.08") {
+  duneVersion = "1";
+})
