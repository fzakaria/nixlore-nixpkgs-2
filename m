From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/4]_ocamlPackages.vlq:_disable_for_OCaml_=E2=89=A5_5.0?=
Date: Thu, 08 Jun 2023 11:45:48 +0000
Message-ID: <236639.patch.69c4c71fc144@nixpkgs.nixlore.dev>
In-Reply-To: <236639@nixpkgs.nixlore.dev>
References: <236639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236639/commits/69c4c71fc144c6622090b9ec826429dde5ac1ce3
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4dd1c4628979623b73ba513760a86be1b4f2866c)
---
 pkgs/development/ocaml-modules/vlq/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/vlq/default.nix b/pkgs/development/ocaml-modules/vlq/default.nix
index 41991cbf7486..a6ba09ebc679 100644
--- a/pkgs/development/ocaml-modules/vlq/default.nix
+++ b/pkgs/development/ocaml-modules/vlq/default.nix
@@ -1,7 +1,10 @@
-{ lib, buildDunePackage, fetchurl
+{ lib, buildDunePackage, fetchurl, ocaml
 , dune-configurator
 }:
 
+lib.throwIf (lib.versionAtLeast ocaml.version "5.0")
+  "vlq is not available for OCaml ${ocaml.version}"
+
 buildDunePackage rec {
   pname = "vlq";
   version = "0.2.1";
@@ -11,8 +14,6 @@ buildDunePackage rec {
     sha256 = "02wr9ph4q0nxmqgbc67ydf165hmrdv9b655krm2glc3ahb6larxi";
   };
 
-  useDune2 = true;
-
   buildInputs = [ dune-configurator ];
 
   meta = {
