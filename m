From: "Jules Aguillon" <juloo.dsi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Add ocamlPackage.yaml-sexp 3.0.0
Date: Mon, 18 Oct 2021 13:59:59 +0000
Message-ID: <142089.patch.1314eecdb802@nixpkgs.nixlore.dev>
In-Reply-To: <142089@nixpkgs.nixlore.dev>
References: <142089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142089/commits/1314eecdb802f80b2e6abfef73dfbd1f9f92e56d
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The part of yaml that requires sexplib is moved to a second package.
---
 .../ocaml-modules/yaml/yaml-sexp.nix          | 23 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/yaml/yaml-sexp.nix

diff --git a/pkgs/development/ocaml-modules/yaml/yaml-sexp.nix b/pkgs/development/ocaml-modules/yaml/yaml-sexp.nix
new file mode 100644
index 000000000000..58f6307b8937
--- /dev/null
+++ b/pkgs/development/ocaml-modules/yaml/yaml-sexp.nix
@@ -0,0 +1,23 @@
+{ lib, fetchurl, buildDunePackage, yaml, dune-configurator, ppx_sexp_conv, sexplib }:
+
+buildDunePackage rec {
+  pname = "yaml-sexp";
+  version = "3.0.0";
+
+  useDune2 = true;
+
+  src = fetchurl {
+    url =
+      "https://github.com/avsm/ocaml-yaml/releases/download/v${version}/yaml-v${version}.tbz";
+    sha256 = "1iws6lbnrrd5hhmm7lczfvqp0aidx5xn7jlqk2s5rjfmj9qf4j2c";
+  };
+
+  propagatedBuildInputs = [ yaml ppx_sexp_conv sexplib ];
+
+  meta = {
+    description = "ocaml-yaml with sexp support";
+    homepage = "https://github.com/avsm/ocaml-yaml";
+    license = lib.licenses.isc;
+    maintainers = [ lib.maintainers.vbgl ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 3a1fc6a93989..329d49323c87 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1408,6 +1408,8 @@ let
 
     yaml = callPackage ../development/ocaml-modules/yaml { };
 
+    yaml-sexp = callPackage ../development/ocaml-modules/yaml/yaml-sexp.nix { };
+
     yojson = callPackage ../development/ocaml-modules/yojson { };
 
     z3 = callPackage ../development/ocaml-modules/z3 {
