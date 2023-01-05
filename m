From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] ocamlPackages.gapi-ocaml: use dune 3
Date: Thu, 05 Jan 2023 11:30:35 +0000
Message-ID: <209150.patch.c14c57a2e7d0@nixpkgs.nixlore.dev>
In-Reply-To: <209150@nixpkgs.nixlore.dev>
References: <209150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209150/commits/c14c57a2e7d07094fa07ba51f312058edad0b16d
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/gapi-ocaml/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/gapi-ocaml/default.nix b/pkgs/development/ocaml-modules/gapi-ocaml/default.nix
index f9e566eb0494..837a481cf1bd 100644
--- a/pkgs/development/ocaml-modules/gapi-ocaml/default.nix
+++ b/pkgs/development/ocaml-modules/gapi-ocaml/default.nix
@@ -6,8 +6,9 @@
 buildDunePackage rec {
   pname = "gapi-ocaml";
   version = "0.4.3";
+  duneVersion = "3";
 
-  minimalOCamlVersion = "4.02";
+  minimalOCamlVersion = "4.08";
 
   src = fetchFromGitHub {
     owner = "astrada";
@@ -18,7 +19,7 @@ buildDunePackage rec {
 
   propagatedBuildInputs = [ cryptokit ocamlnet ocurl yojson ];
 
-  doCheck = lib.versionAtLeast ocaml.version "4.04";
+  doCheck = true;
   checkInputs = [ ounit2 ];
 
   meta = {
