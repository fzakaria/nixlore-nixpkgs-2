From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ocamlPackages.cinaps: init at 0.14.0
Date: Tue, 08 Dec 2020 13:32:53 +0000
Message-ID: <106350.patch.c8b50852b869@nixpkgs.nixlore.dev>
In-Reply-To: <106350@nixpkgs.nixlore.dev>
References: <106350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106350/commits/c8b50852b8695f1edca1100bb99d9b61f520bf69
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/cinaps/default.nix          | 31 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/cinaps/default.nix

diff --git a/pkgs/development/ocaml-modules/cinaps/default.nix b/pkgs/development/ocaml-modules/cinaps/default.nix
new file mode 100644
index 000000000000..68efdb7b1075
--- /dev/null
+++ b/pkgs/development/ocaml-modules/cinaps/default.nix
@@ -0,0 +1,31 @@
+{ lib, buildDunePackage, fetchurl, re, ppx_jane }:
+
+let
+  major = "0.14";
+in
+
+buildDunePackage rec {
+  pname = "cinaps";
+  version = "${major}.0";
+
+  minimumOCamlVersion = "4.07";
+
+  src = fetchurl {
+    url = "https://ocaml.janestreet.com/ocaml-core/v${major}/files/cinaps-v${version}.tar.gz";
+    sha256 = "1zacmcp97c75r03l1p9wpg81qj9g2r52dhiag7xqhn94q33zklcc";
+  };
+
+  useDune2 = true;
+
+  propagatedBuildInputs = [ re ];
+
+  doCheck = true;
+  checkInputs = [ ppx_jane ];
+
+  meta = with lib; {
+    description = "Trivial Metaprogramming tool using the OCaml toplevel";
+    license = licenses.mit;
+    maintainers = [ maintainers.sternenseemann ];
+    homepage = "https://github.com/ocaml-ppx/cinaps";
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 6fe157d2ea2b..b41562594b47 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -129,6 +129,8 @@ let
 
     cil = callPackage ../development/ocaml-modules/cil { };
 
+    cinaps = callPackage ../development/ocaml-modules/cinaps { };
+
     cmdliner = callPackage ../development/ocaml-modules/cmdliner { };
 
     cohttp = callPackage ../development/ocaml-modules/cohttp { };
