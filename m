From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/68] ocamlPackages.cstruct: 6.0.1 -> 6.1.0
Date: Mon, 01 Aug 2022 01:26:17 +0000
Message-ID: <184394.patch.a84673cf5d0a@nixpkgs.nixlore.dev>
In-Reply-To: <184394@nixpkgs.nixlore.dev>
References: <184394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184394/commits/a84673cf5d0a93ec8e49035740c7cc5c00295cc0
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/cstruct/async.nix   |  3 ++-
 pkgs/development/ocaml-modules/cstruct/default.nix | 10 +++++-----
 2 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/ocaml-modules/cstruct/async.nix b/pkgs/development/ocaml-modules/cstruct/async.nix
index 579f12776c08..6f7e46ac31d0 100644
--- a/pkgs/development/ocaml-modules/cstruct/async.nix
+++ b/pkgs/development/ocaml-modules/cstruct/async.nix
@@ -1,4 +1,4 @@
-{ lib, buildDunePackage, cstruct, async_unix }:
+{ lib, buildDunePackage, cstruct, async_unix, async }:
 
 buildDunePackage rec {
   pname = "cstruct-async";
@@ -7,5 +7,6 @@ buildDunePackage rec {
   propagatedBuildInputs = [
     async_unix
     cstruct
+    async
   ];
 }
diff --git a/pkgs/development/ocaml-modules/cstruct/default.nix b/pkgs/development/ocaml-modules/cstruct/default.nix
index 70f49ab14702..19dece9a1022 100644
--- a/pkgs/development/ocaml-modules/cstruct/default.nix
+++ b/pkgs/development/ocaml-modules/cstruct/default.nix
@@ -1,19 +1,19 @@
-{ lib, fetchurl, buildDunePackage, bigarray-compat, alcotest, ocaml }:
+{ lib, fetchurl, buildDunePackage, fmt, crowbar, alcotest, ocaml }:
 
 buildDunePackage rec {
   pname = "cstruct";
-  version = "6.0.1";
+  version = "6.1.0";
 
   useDune2 = true;
 
   minimumOCamlVersion = "4.03";
 
   src = fetchurl {
-    url = "https://github.com/mirage/ocaml-cstruct/releases/download/v${version}/cstruct-v${version}.tbz";
-    sha256 = "4a67bb8f042753453c59eabf0e47865631253ba694091ce6062aac05d47a9bed";
+    url = "https://github.com/mirage/ocaml-cstruct/releases/download/v${version}/cstruct-${version}.tbz";
+    sha256 = "12qxkyb5q1v2g5b8bcsnvvg7p5gyscpfcqlxbngcjj3hddyjs3ag";
   };
 
-  propagatedBuildInputs = [ bigarray-compat ];
+  propagatedBuildInputs = [ fmt crowbar ];
 
   # alcotest isn't available for OCaml < 4.05 due to fmt
   doCheck = lib.versionAtLeast ocaml.version "4.05";
