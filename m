From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocaml-ng.ocamlPackages_4_12: use ppxlib 0.22.0
Date: Thu, 18 Mar 2021 10:26:47 +0000
Message-ID: <116730.patch.6719514533b7@nixpkgs.nixlore.dev>
In-Reply-To: <116730@nixpkgs.nixlore.dev>
References: <116730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116730/commits/6719514533b7993ec3e4a6906785bceda2e1dcee
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.15.0 still uses ocaml-migrate-parsetree 1.8.0 which has no support for
OCaml 4.12, so it makes no sense defaulting to that version.
---
 pkgs/development/ocaml-modules/ppxlib/default.nix | 3 +--
 pkgs/top-level/ocaml-packages.nix                 | 9 ++++++++-
 2 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ppxlib/default.nix b/pkgs/development/ocaml-modules/ppxlib/default.nix
index 11b608e6ef5c..5adde017f26d 100644
--- a/pkgs/development/ocaml-modules/ppxlib/default.nix
+++ b/pkgs/development/ocaml-modules/ppxlib/default.nix
@@ -1,5 +1,4 @@
-{ lib, fetchFromGitHub, buildDunePackage, ocaml
-, version ? if lib.versionAtLeast ocaml.version "4.07" then "0.15.0" else "0.13.0"
+{ lib, fetchFromGitHub, buildDunePackage, ocaml, version
 , ocaml-compiler-libs, ocaml-migrate-parsetree, ppx_derivers, stdio
 , stdlib-shims, ocaml-migrate-parsetree-2-1
 }:
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index a0556ccecb16..b9592778218c 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -929,7 +929,14 @@ let
 
     ppxfind = callPackage ../development/ocaml-modules/ppxfind { };
 
-    ppxlib = callPackage ../development/ocaml-modules/ppxlib { };
+    ppxlib = callPackage ../development/ocaml-modules/ppxlib {
+      version =
+        if lib.versionAtLeast ocaml.version "4.12"
+        then "0.22.0"
+        else if lib.versionAtLeast ocaml.version "4.07"
+        then "0.15.0"
+        else "0.13.0";
+    };
 
     psmt2-frontend = callPackage ../development/ocaml-modules/psmt2-frontend { };
 
