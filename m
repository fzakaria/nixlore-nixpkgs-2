From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] ocamlPackages.pyml: init at 20210226
Date: Tue, 17 Aug 2021 11:02:28 +0000
Message-ID: <134424.patch.e19688a5a068@nixpkgs.nixlore.dev>
In-Reply-To: <134424@nixpkgs.nixlore.dev>
References: <134424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134424/commits/e19688a5a068ca40643482984154ec0d90796885
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Vincent Laporte <vbgl@users.noreply.github.com>
---
 .../ocaml-modules/pyml/default.nix            | 44 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/pyml/default.nix

diff --git a/pkgs/development/ocaml-modules/pyml/default.nix b/pkgs/development/ocaml-modules/pyml/default.nix
new file mode 100644
index 000000000000..7bc794fa2487
--- /dev/null
+++ b/pkgs/development/ocaml-modules/pyml/default.nix
@@ -0,0 +1,44 @@
+{ stdenv, lib, fetchFromGitHub, ocaml, findlib, utop, python3, stdcompat, ncurses }:
+
+stdenv.mkDerivation rec {
+  pname = "pyml";
+  version = "20210226";
+
+  src = fetchFromGitHub {
+    owner  = "thierry-martinez";
+    repo   = pname;
+    rev    = version;
+    sha256 = "15xk6bgdzsf04d6wdjpr3s1ci2g7d7qnbq3102avkz179d5n62h7";
+  };
+
+  buildInputs = [
+    ocaml
+    findlib
+    utop
+    ncurses
+  ];
+
+  propagatedBuildInputs = [
+    python3
+    stdcompat
+  ];
+
+  buildPhase = ''
+    make all pymltop pymlutop PREFIX=$out
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    mkdir -p $OCAMLFIND_DESTDIR/stublibs
+    make install PREFIX=$out
+    runHook postInstall
+  '';
+
+  doCheck = true;
+
+  meta = {
+    description = "OCaml bindings for Python";
+    license = lib.licenses.bsd2;
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 9b5c24f6b70e..1966d836e6f7 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1184,6 +1184,8 @@ let
 
     pycaml = callPackage ../development/ocaml-modules/pycaml { };
 
+    pyml = callPackage ../development/ocaml-modules/pyml { };
+
     qcheck-alcotest = callPackage ../development/ocaml-modules/qcheck/alcotest.nix { };
 
     qcheck-core = callPackage ../development/ocaml-modules/qcheck/core.nix { };
