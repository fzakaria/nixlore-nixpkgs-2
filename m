From: "Niols" <niols@niols.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] ocamlPackages.opam-solver: init at 2.1.4
Date: Tue, 18 Apr 2023 01:19:38 +0000
Message-ID: <226748.patch.c4e15b5a976a@nixpkgs.nixlore.dev>
In-Reply-To: <226748@nixpkgs.nixlore.dev>
References: <226748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226748/commits/c4e15b5a976aa9cf506da4c69cf65d9253ffb835
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/opam-solver/default.nix     | 30 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/opam-solver/default.nix

diff --git a/pkgs/development/ocaml-modules/opam-solver/default.nix b/pkgs/development/ocaml-modules/opam-solver/default.nix
new file mode 100644
index 000000000000..4f7c02aa9da6
--- /dev/null
+++ b/pkgs/development/ocaml-modules/opam-solver/default.nix
@@ -0,0 +1,30 @@
+{ lib, buildDunePackage
+, opam, unzip
+, opam-format, mccs, dose3, cudf, re, opam-0install-cudf
+}:
+
+buildDunePackage rec {
+  pname = "opam-solver";
+  inherit (opam) src version;
+
+  duneVersion = "3";
+
+  nativeBuildInputs = [ unzip ];
+
+  propagatedBuildInputs = [
+    opam-format
+    mccs
+    dose3
+    cudf
+    re
+    opam-0install-cudf
+  ];
+
+  # get rid of check for curl at configure time
+  configureFlags = [ "--disable-checks" ];
+
+  meta = opam.meta // {
+    description = "Solver library for opam";
+    maintainers = with lib.maintainers; [ niols ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index dbe336187d73..0f3e5905b5e9 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1227,6 +1227,8 @@ let
       inherit (pkgs) unzip;
     };
 
+    opam-solver = callPackage ../development/ocaml-modules/opam-solver { };
+
     opam-state = callPackage ../development/ocaml-modules/opam-state {
       inherit (pkgs) unzip;
     };
