From: "Niols" <niols@niols.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] ocamlPackages.opam-0install: init at 0.4.3
Date: Tue, 18 Apr 2023 01:19:41 +0000
Message-ID: <226748.patch.49fece367c5d@nixpkgs.nixlore.dev>
In-Reply-To: <226748@nixpkgs.nixlore.dev>
References: <226748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226748/commits/49fece367c5dae2861453f70fc5931cab1b198cb
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/opam-0install/default.nix   | 42 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  4 ++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/opam-0install/default.nix

diff --git a/pkgs/development/ocaml-modules/opam-0install/default.nix b/pkgs/development/ocaml-modules/opam-0install/default.nix
new file mode 100644
index 000000000000..52d2af13dda2
--- /dev/null
+++ b/pkgs/development/ocaml-modules/opam-0install/default.nix
@@ -0,0 +1,42 @@
+{ lib, fetchFromGitHub, buildDunePackage
+, fmt, cmdliner, opam-state, opam-file-format
+, astring, alcotest, opam-client, opam-solver
+, ... ## 0install-solver
+}@inputs:
+
+buildDunePackage rec {
+  pname = "opam-0install";
+  version = "0.4.3";
+
+  duneVersion = "3";
+
+  src = fetchFromGitHub {
+    owner = "ocaml-opam";
+    repo = "opam-0install-solver";
+    rev = "v${version}";
+    sha256 = "sha256-ExF5R2lu5vKJ7uoIn/O8/CMEPuUTOSV4LDA/3W7AKJE=";
+  };
+
+  propagatedBuildInputs = [
+    inputs."0install-solver"
+    cmdliner
+    fmt
+    opam-file-format
+    opam-state
+  ];
+
+  doCheck = true;
+  checkInputs = [
+    astring
+    alcotest
+    opam-client
+    opam-solver
+  ];
+
+  meta = {
+    description = "Opam solver using 0install backend";
+    license = lib.licenses.isc;
+    maintainers = [ lib.maintainers.niols ];
+    homepage = "https://github.com/ocaml-opam/opam-0install-solver";
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 8a7e0c3796db..05036e33663e 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1221,6 +1221,10 @@ let
 
     omd = callPackage ../development/ocaml-modules/omd { };
 
+    opam-0install = callPackage ../development/ocaml-modules/opam-0install {
+        inherit (self) "0install-solver";
+    };
+
     opam-client = callPackage ../development/ocaml-modules/opam-client { };
 
     opam-core = callPackage ../development/ocaml-modules/opam-core {
