From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.phylogenetics: run full test suite
Date: Mon, 21 Nov 2022 21:37:10 +0000
Message-ID: <202248.patch.c86f1e1036da@nixpkgs.nixlore.dev>
In-Reply-To: <202248@nixpkgs.nixlore.dev>
References: <202248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202248/commits/c86f1e1036da79245a22be77a1e7c18b5298bac6
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of upstream commit
https://github.com/biocaml/phylogenetics/commit/a107e96fa64fecb75a9e855293b2822196540b31
, the full tests using `bppsuite`, although barely longer than the short
tests, were not being run.
---
 pkgs/development/ocaml-modules/phylogenetics/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/ocaml-modules/phylogenetics/default.nix b/pkgs/development/ocaml-modules/phylogenetics/default.nix
index 1cf9651e6ecc..f3df658b6d59 100644
--- a/pkgs/development/ocaml-modules/phylogenetics/default.nix
+++ b/pkgs/development/ocaml-modules/phylogenetics/default.nix
@@ -40,6 +40,11 @@ buildDunePackage rec {
     printbox-text
   ];
 
+  checkPhase = ''
+    runHook preCheck
+    dune build @app/fulltest
+    runHook postCheck
+  '';
   doCheck = true;
 
   meta = with lib; {
