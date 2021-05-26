From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/20] ocamlPackages.pycaml: run phase hooks
Date: Wed, 26 May 2021 14:48:00 +0000
Message-ID: <124504.patch.fc0cd2432819@nixpkgs.nixlore.dev>
In-Reply-To: <124504@nixpkgs.nixlore.dev>
References: <124504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124504/commits/fc0cd243281940425551febbf2a85317f35281f2
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/pycaml/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/pycaml/default.nix b/pkgs/development/ocaml-modules/pycaml/default.nix
index 1aa2590f2ae5..04304e6499c5 100644
--- a/pkgs/development/ocaml-modules/pycaml/default.nix
+++ b/pkgs/development/ocaml-modules/pycaml/default.nix
@@ -31,10 +31,12 @@ stdenv.mkDerivation {
 
   # the Makefile is not shipped with an install target, hence we do it ourselves.
   installPhase = ''
+    runHook preInstall
     ocamlfind install pycaml \
      dllpycaml_stubs.so libpycaml_stubs.a pycaml.a pycaml.cma \
      pycaml.cmi pycaml.cmo pycaml.cmx pycaml.cmxa \
      META
+    runHook postInstall
   '';
 
   meta = {
