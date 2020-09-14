From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@inria.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.graphql_ppx: 0.7.1 -> 1.0.1
Date: Mon, 14 Sep 2020 12:46:10 +0000
Message-ID: <97977.patch.d1184995f18e@nixpkgs.nixlore.dev>
In-Reply-To: <97977@nixpkgs.nixlore.dev>
References: <97977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97977/commits/d1184995f18ea416de6d572af430b5d9213c1044
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/graphql_ppx/default.nix            | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/ocaml-modules/graphql_ppx/default.nix b/pkgs/development/ocaml-modules/graphql_ppx/default.nix
index 59e832291f6f..f75465e99a27 100644
--- a/pkgs/development/ocaml-modules/graphql_ppx/default.nix
+++ b/pkgs/development/ocaml-modules/graphql_ppx/default.nix
@@ -1,26 +1,28 @@
 { lib, buildDunePackage, fetchFromGitHub, alcotest, cppo
-, ocaml-migrate-parsetree, ppx_tools_versioned, reason, result, yojson }:
+, ocaml-migrate-parsetree, ppx_tools_versioned, reason, yojson }:
 
 buildDunePackage rec {
   pname = "graphql_ppx";
-  version = "0.7.1";
+  version = "1.0.1";
 
   minimumOCamlVersion = "4.06";
 
   src = fetchFromGitHub {
     owner = "reasonml-community";
-    repo = "graphql_ppx";
+    repo = "graphql-ppx";
     rev = "v${version}";
-    sha256 = "0gpzwcnss9c82whncyxfm6gwlkgh9hy90329hrazny32ybb470zh";
+    sha256 = "0lvmv1sb0ca9mja6di1dbmsgjqgj3w9var4amv1iz9nhwjjx4cpi";
   };
 
   propagatedBuildInputs =
-    [ cppo ocaml-migrate-parsetree ppx_tools_versioned reason result yojson ];
+    [ cppo ocaml-migrate-parsetree ppx_tools_versioned reason yojson ];
 
   checkInputs = lib.optional doCheck alcotest;
 
   doCheck = false;
 
+  useDune2 = true;
+
   meta = {
     homepage = "https://github.com/reasonml-community/graphql_ppx";
     description = "GraphQL PPX rewriter for Bucklescript/ReasonML";
