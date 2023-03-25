From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ocamlPackages.csexp: remove result from dependencies
Date: Sat, 25 Mar 2023 15:23:47 +0000
Message-ID: <223084.patch.b947c0575ab3@nixpkgs.nixlore.dev>
In-Reply-To: <223084@nixpkgs.nixlore.dev>
References: <223084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223084/commits/b947c0575ab3c07b64ed052df5332d4ab3ac2741
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`result` was removed from dependencies in csexp 1.5.1
---
 pkgs/development/ocaml-modules/csexp/default.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/development/ocaml-modules/csexp/default.nix b/pkgs/development/ocaml-modules/csexp/default.nix
index 1144a8b652b2..4b0df7e1f31c 100644
--- a/pkgs/development/ocaml-modules/csexp/default.nix
+++ b/pkgs/development/ocaml-modules/csexp/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchurl, buildDunePackage, result }:
+{ lib, fetchurl, buildDunePackage }:
 
 buildDunePackage rec {
   pname = "csexp";
@@ -11,10 +11,6 @@ buildDunePackage rec {
 
   minimalOCamlVersion = "4.03";
 
-  propagatedBuildInputs = [
-    result
-  ];
-
   meta = with lib; {
     homepage = "https://github.com/ocaml-dune/csexp/";
     description = "Minimal support for Canonical S-expressions";
