From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/20] ocamlPackages.cstruct: remove unnecessary conditionals
Date: Wed, 26 May 2021 14:47:49 +0000
Message-ID: <124504.patch.a58e9ca6c1df@nixpkgs.nixlore.dev>
In-Reply-To: <124504@nixpkgs.nixlore.dev>
References: <124504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124504/commits/a58e9ca6c1df06fc7b5f4c12194a046e41712a08
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't have a cstruct < 3 version anymore, so the conditional serves
no purpose.
---
 pkgs/development/ocaml-modules/cstruct/lwt.nix  | 4 ----
 pkgs/development/ocaml-modules/cstruct/ppx.nix  | 4 ----
 pkgs/development/ocaml-modules/cstruct/sexp.nix | 4 ----
 pkgs/development/ocaml-modules/cstruct/unix.nix | 4 ----
 4 files changed, 16 deletions(-)

diff --git a/pkgs/development/ocaml-modules/cstruct/lwt.nix b/pkgs/development/ocaml-modules/cstruct/lwt.nix
index df8941d1260d..0a628cd0553d 100644
--- a/pkgs/development/ocaml-modules/cstruct/lwt.nix
+++ b/pkgs/development/ocaml-modules/cstruct/lwt.nix
@@ -1,9 +1,5 @@
 { lib, buildDunePackage, cstruct, lwt }:
 
-if !lib.versionAtLeast (cstruct.version or "1") "3"
-then cstruct
-else
-
 buildDunePackage {
   pname = "cstruct-lwt";
   inherit (cstruct) version src useDune2 meta;
diff --git a/pkgs/development/ocaml-modules/cstruct/ppx.nix b/pkgs/development/ocaml-modules/cstruct/ppx.nix
index aa003295e908..c628b7a27f3d 100644
--- a/pkgs/development/ocaml-modules/cstruct/ppx.nix
+++ b/pkgs/development/ocaml-modules/cstruct/ppx.nix
@@ -3,10 +3,6 @@
 , fetchpatch
 }:
 
-if !lib.versionAtLeast (cstruct.version or "1") "3"
-then cstruct
-else
-
 buildDunePackage {
   pname = "ppx_cstruct";
   inherit (cstruct) version src useDune2 meta;
diff --git a/pkgs/development/ocaml-modules/cstruct/sexp.nix b/pkgs/development/ocaml-modules/cstruct/sexp.nix
index b04810e48038..fb79b2c46b6a 100644
--- a/pkgs/development/ocaml-modules/cstruct/sexp.nix
+++ b/pkgs/development/ocaml-modules/cstruct/sexp.nix
@@ -1,9 +1,5 @@
 { lib, buildDunePackage, ocaml, alcotest, cstruct, sexplib }:
 
-if !lib.versionAtLeast (cstruct.version or "1") "3"
-then cstruct
-else
-
 buildDunePackage rec {
   pname = "cstruct-sexp";
   inherit (cstruct) version src useDune2 meta;
diff --git a/pkgs/development/ocaml-modules/cstruct/unix.nix b/pkgs/development/ocaml-modules/cstruct/unix.nix
index 1ea27bb04de4..0642011f2491 100644
--- a/pkgs/development/ocaml-modules/cstruct/unix.nix
+++ b/pkgs/development/ocaml-modules/cstruct/unix.nix
@@ -1,9 +1,5 @@
 { lib, buildDunePackage, cstruct }:
 
-if !lib.versionAtLeast (cstruct.version or "1") "3"
-then cstruct
-else
-
 buildDunePackage {
   pname = "cstruct-unix";
   inherit (cstruct) version src useDune2 meta;
