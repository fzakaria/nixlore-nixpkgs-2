From: "Jules Aguillon" <juloo.dsi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ocamlPackages.yaml-sexp: Inherit from the main package
Date: Mon, 18 Oct 2021 14:00:00 +0000
Message-ID: <142089.patch.5f13a342524a@nixpkgs.nixlore.dev>
In-Reply-To: <142089@nixpkgs.nixlore.dev>
References: <142089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142089/commits/5f13a342524ad192ecfb3229f8e10fc485d89757
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/yaml/yaml-sexp.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/ocaml-modules/yaml/yaml-sexp.nix b/pkgs/development/ocaml-modules/yaml/yaml-sexp.nix
index 58f6307b8937..960361458440 100644
--- a/pkgs/development/ocaml-modules/yaml/yaml-sexp.nix
+++ b/pkgs/development/ocaml-modules/yaml/yaml-sexp.nix
@@ -2,22 +2,12 @@
 
 buildDunePackage rec {
   pname = "yaml-sexp";
-  version = "3.0.0";
 
-  useDune2 = true;
-
-  src = fetchurl {
-    url =
-      "https://github.com/avsm/ocaml-yaml/releases/download/v${version}/yaml-v${version}.tbz";
-    sha256 = "1iws6lbnrrd5hhmm7lczfvqp0aidx5xn7jlqk2s5rjfmj9qf4j2c";
-  };
+  inherit (yaml) version src useDune2;
 
   propagatedBuildInputs = [ yaml ppx_sexp_conv sexplib ];
 
-  meta = {
+  meta = yaml.meta // {
     description = "ocaml-yaml with sexp support";
-    homepage = "https://github.com/avsm/ocaml-yaml";
-    license = lib.licenses.isc;
-    maintainers = [ lib.maintainers.vbgl ];
   };
 }
