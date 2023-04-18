From: "Niols" <niols@niols.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] ocamlPackages.opam-0install-cudf: init at 0.4.3
Date: Tue, 18 Apr 2023 01:19:42 +0000
Message-ID: <226748.patch.ffb3caf5273b@nixpkgs.nixlore.dev>
In-Reply-To: <226748@nixpkgs.nixlore.dev>
References: <226748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226748/commits/ffb3caf5273b268b922a93ccf51aca310581a796
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/opam-0install/cudf.nix      | 24 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  4 ++++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/opam-0install/cudf.nix

diff --git a/pkgs/development/ocaml-modules/opam-0install/cudf.nix b/pkgs/development/ocaml-modules/opam-0install/cudf.nix
new file mode 100644
index 000000000000..dee26eb66ff6
--- /dev/null
+++ b/pkgs/development/ocaml-modules/opam-0install/cudf.nix
@@ -0,0 +1,24 @@
+{ lib, buildDunePackage
+, opam-0install
+, cudf
+, ...
+}@inputs:
+
+buildDunePackage {
+  pname = "opam-0install-cudf";
+  inherit (opam-0install) version src;
+
+  duneVersion = "3";
+
+  propagatedBuildInputs = [
+    cudf
+    inputs."0install-solver"
+  ];
+
+  doCheck = true;
+  checkInputs = [];
+
+  meta = opam-0install.meta // {
+    description = "Opam solver using 0install backend using the CUDF interface";
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 05036e33663e..c20b37ce78ea 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1225,6 +1225,10 @@ let
         inherit (self) "0install-solver";
     };
 
+    opam-0install-cudf = callPackage ../development/ocaml-modules/opam-0install/cudf.nix {
+        inherit (self) "0install-solver";
+    };
+
     opam-client = callPackage ../development/ocaml-modules/opam-client { };
 
     opam-core = callPackage ../development/ocaml-modules/opam-core {
