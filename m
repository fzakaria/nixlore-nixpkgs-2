From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ocamlPackages.pfff: init at 2021-12-14
Date: Wed, 22 Dec 2021 09:31:46 +0000
Message-ID: <151722.patch.a2e8bd1d56bc@nixpkgs.nixlore.dev>
In-Reply-To: <151722@nixpkgs.nixlore.dev>
References: <151722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151722/commits/a2e8bd1d56bc8b6ed3d5064a6c98955fea941894
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/pfff/default.nix            | 90 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 92 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/pfff/default.nix

diff --git a/pkgs/development/ocaml-modules/pfff/default.nix b/pkgs/development/ocaml-modules/pfff/default.nix
new file mode 100644
index 000000000000..d148d3e1991c
--- /dev/null
+++ b/pkgs/development/ocaml-modules/pfff/default.nix
@@ -0,0 +1,90 @@
+{ buildDunePackage
+, lib
+, fetchFromGitHub
+, ocaml
+, opam
+, perl
+, dune_2
+, ocamlgraph
+, yojson
+, menhir
+, grain_dypgen
+, ppx_deriving
+, ppx_hash
+, ppxlib
+, uutf
+, uucp
+, alcotest
+, ansiterminal
+, easy_logging
+, easy_logging_yojson
+}:
+
+buildDunePackage rec {
+  pname = "pfff";
+  version = "2021-12-14";
+
+  src = fetchFromGitHub {
+    owner = "returntocorp";
+    repo = "pfff";
+    rev = "0a3be7857551b69c430dc081575f9daef8ac85a0";
+    sha256 = "YA/BN6AFXLyeT3SxCixqtzKgd4LfrDNqw1IEEsHDs+c=";
+  };
+
+  nativeBuildInputs = [
+    ocaml
+    opam
+    perl
+    dune_2
+    menhir
+    grain_dypgen
+  ];
+
+  propagatedBuildInputs = [
+    ocamlgraph
+    yojson
+    grain_dypgen
+    ppx_deriving
+    ppx_hash
+    ppxlib
+    uutf
+    uucp
+    alcotest
+    ansiterminal
+    easy_logging
+    easy_logging_yojson
+  ];
+
+  useDune2 = true;
+  strictDeps = true;
+
+  postPatch = ''
+    patchShebangs ./configure
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    dune build ''${enableParallelBuilding:+-j $NIX_BUILD_CORES}
+    runHook postBuild
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+    dune runtest ''${enableParallelBuilding:+-j $NIX_BUILD_CORES}
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    dune install --prefix $out --libdir $OCAMLFIND_DESTDIR
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Tools and APIs for program analysis, code visualization, refactoring";
+    homepage = "https://github.com/returntocorp/pfff/wiki";
+    license = licenses.lgpl21Only;
+    maintainers = [ ];
+    platforms = ocaml.meta.platforms or [];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index f478a3d89c39..bdabf8f7afeb 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -918,6 +918,8 @@ let
 
     pgocaml = callPackage ../development/ocaml-modules/pgocaml {};
 
+    pfff = callPackage ../development/ocaml-modules/pfff {};
+
     pgocaml_ppx = callPackage ../development/ocaml-modules/pgocaml/ppx.nix {};
 
     ocaml-r = callPackage ../development/ocaml-modules/ocaml-r { };
