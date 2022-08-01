From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/68] ocamlPackages.crowbar: 0.2 -> 0.2.1
Date: Mon, 01 Aug 2022 01:26:16 +0000
Message-ID: <184394.patch.37b8b3b48bad@nixpkgs.nixlore.dev>
In-Reply-To: <184394@nixpkgs.nixlore.dev>
References: <184394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184394/commits/37b8b3b48bad20aba34553b783fc3f2eb87d028f
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/crowbar/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/ocaml-modules/crowbar/default.nix b/pkgs/development/ocaml-modules/crowbar/default.nix
index 3557c22bc144..67119a6b3d6f 100644
--- a/pkgs/development/ocaml-modules/crowbar/default.nix
+++ b/pkgs/development/ocaml-modules/crowbar/default.nix
@@ -1,9 +1,9 @@
-{ lib, stdenv, buildDunePackage, fetchFromGitHub, ocplib-endian, cmdliner, afl-persistent
+{ lib, stdenv, buildDunePackage, fetchFromGitHub, ocplib-endian, cmdliner_1_1, afl-persistent
 , calendar, fpath, pprint, uutf, uunf, uucp }:
 
 buildDunePackage rec {
   pname = "crowbar";
-  version = "0.2";
+  version = "0.2.1";
 
   useDune2 = true;
 
@@ -11,18 +11,18 @@ buildDunePackage rec {
     owner  = "stedolan";
     repo   = pname;
     rev    = "v${version}";
-    sha256 = "0wjfc9irvirfkic32ivvj6qb7r838w08b0d3vmngigbjpjyc9b14";
+    sha256 = "11f3kiw58g8njx15akx16xcplzvzdw9y6c4jpyfxylkxws4g0f6j";
   };
 
   minimalOCamlVersion = "4.08";
 
   # Fix tests with pprint ≥ 20220103
-  patches = [ ./pprint.patch ];
+  # patches = [ ./pprint.patch ];
 
   # disable xmldiff tests, so we don't need to package unmaintained and legacy pkgs
   postPatch = "rm -rf examples/xmldiff";
 
-  propagatedBuildInputs = [ ocplib-endian cmdliner afl-persistent ];
+  propagatedBuildInputs = [ ocplib-endian cmdliner_1_1 afl-persistent ];
   checkInputs = [ calendar fpath pprint uutf uunf uucp ];
   # uunf is broken on aarch64
   doCheck = !stdenv.isAarch64;
