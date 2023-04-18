From: "Niols" <niols@niols.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] ocamlPackages.opam-client: init at 2.1.4
Date: Tue, 18 Apr 2023 01:19:37 +0000
Message-ID: <226748.patch.23e05432b5d3@nixpkgs.nixlore.dev>
In-Reply-To: <226748@nixpkgs.nixlore.dev>
References: <226748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226748/commits/23e05432b5d368e3d8afc1e7d0dd79b144884785
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/opam-client/default.nix     | 30 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/opam-client/default.nix

diff --git a/pkgs/development/ocaml-modules/opam-client/default.nix b/pkgs/development/ocaml-modules/opam-client/default.nix
new file mode 100644
index 000000000000..7eb1c78fc912
--- /dev/null
+++ b/pkgs/development/ocaml-modules/opam-client/default.nix
@@ -0,0 +1,30 @@
+{ lib, buildDunePackage
+, opam, unzip
+, opam-state, opam-solver, base64, opam-repository, re, cmdliner
+}:
+
+buildDunePackage rec {
+  pname = "opam-client";
+  inherit (opam) src version;
+
+  duneVersion = "3";
+
+  nativeBuildInputs = [ unzip ];
+
+  propagatedBuildInputs = [
+    opam-state
+    opam-solver
+    base64
+    opam-repository
+    re
+    cmdliner
+  ];
+
+  # get rid of check for curl at configure time
+  configureFlags = [ "--disable-checks" ];
+
+  meta = opam.meta // {
+    description = "Client library for opam";
+    maintainers = with lib.maintainers; [ niols ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 0241a4a87212..dbe336187d73 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1211,6 +1211,8 @@ let
 
     omd = callPackage ../development/ocaml-modules/omd { };
 
+    opam-client = callPackage ../development/ocaml-modules/opam-client { };
+
     opam-core = callPackage ../development/ocaml-modules/opam-core {
       inherit (pkgs) opam unzip;
     };
