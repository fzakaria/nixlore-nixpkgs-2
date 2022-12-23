From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ppx_tools: enable for OCaml 5 & use dune 3
Date: Fri, 23 Dec 2022 23:31:34 +0000
Message-ID: <207481.patch.7a73951c5300@nixpkgs.nixlore.dev>
In-Reply-To: <207481@nixpkgs.nixlore.dev>
References: <207481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207481/commits/7a73951c53002da3ccc3f110fcdbe584b6a46397
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ppx_tools/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/ppx_tools/default.nix b/pkgs/development/ocaml-modules/ppx_tools/default.nix
index cc525d1d1e95..d3af0ea154ea 100644
--- a/pkgs/development/ocaml-modules/ppx_tools/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_tools/default.nix
@@ -34,6 +34,7 @@ let param =
   "4.12" = v6_6;
   "4.13" = v6_6;
   "4.14" = v6_6;
+  "5.0" = v6_6;
 }.${ocaml.meta.branch};
 in
 
@@ -56,6 +57,7 @@ then
   buildDunePackage {
     inherit pname src meta;
     inherit (param) version buildInputs nativeBuildInputs;
+    duneVersion = "3";
 
     strictDeps = true;
   }
