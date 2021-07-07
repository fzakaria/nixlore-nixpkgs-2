From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Move tezos-rust-libs to generic libraries
Date: Wed, 07 Jul 2021 07:13:08 +0000
Message-ID: <129509.patch.d5e56072aa9d@nixpkgs.nixlore.dev>
In-Reply-To: <129509@nixpkgs.nixlore.dev>
References: <129509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129509/commits/d5e56072aa9dace4e0cc27167df8060356e3a47d
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/tezos-rust-libs/default.nix     | 36 ++++++++++++++++++
 .../ocaml-modules/bls12-381/default.nix       |  2 +-
 .../ocaml-modules/tezos-rust-libs/default.nix | 38 -------------------
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/ocaml-packages.nix             |  2 -
 5 files changed, 39 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/development/libraries/tezos-rust-libs/default.nix
 delete mode 100644 pkgs/development/ocaml-modules/tezos-rust-libs/default.nix

diff --git a/pkgs/development/libraries/tezos-rust-libs/default.nix b/pkgs/development/libraries/tezos-rust-libs/default.nix
new file mode 100644
index 000000000000..bd406d632455
--- /dev/null
+++ b/pkgs/development/libraries/tezos-rust-libs/default.nix
@@ -0,0 +1,36 @@
+{ lib, fetchFromGitLab, rustPlatform }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "tezos-rust-libs";
+  version = "1.0";
+
+  src = fetchFromGitLab {
+    owner = "tezos";
+    repo = "tezos-rust-libs";
+    rev = "v${version}";
+    sha256 = "1ffkzbvb0ls4wk9205g3xh2c26cmwnl68x43gh6dm9z4xsic94v5";
+  };
+
+  cargoSha256 = "0dgyqfr3dvvdwdi1wvpd7v9j21740jy4zwrwiwknw7csb4bq9wfx";
+
+  preBuild = ''
+    mkdir .cargo
+    mv cargo-config .cargo/config
+  '';
+
+  postInstall = ''
+    mkdir $out/lib/tezos-rust-libs
+    cp -r rustc-bls12-381/include $out/include
+    cp $out/lib/librustc_bls12_381.a $out/lib/tezos-rust-libs
+    cp $out/lib/librustzcash.a $out/lib/tezos-rust-libs
+  '';
+
+  doCheck = true;
+
+  meta = {
+    homepage = "https://gitlab.com/tezos/tezos-rust-libs";
+    description = "Tezos: all rust dependencies and their dependencies";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.ulrikstrid ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/bls12-381/default.nix b/pkgs/development/ocaml-modules/bls12-381/default.nix
index 596b940ae2e3..56c5e57b8f52 100644
--- a/pkgs/development/ocaml-modules/bls12-381/default.nix
+++ b/pkgs/development/ocaml-modules/bls12-381/default.nix
@@ -24,7 +24,7 @@ buildDunePackage rec {
   ];
 
   # This is a hack to work around the hack used in the dune files
-  OPAM_SWITCH_PREFIX = "${tezos-rust-libs}/lib/ocaml/${ocaml.version}/site-lib";
+  OPAM_SWITCH_PREFIX = "${tezos-rust-libs}";
 
   doCheck = true;
 
diff --git a/pkgs/development/ocaml-modules/tezos-rust-libs/default.nix b/pkgs/development/ocaml-modules/tezos-rust-libs/default.nix
deleted file mode 100644
index 509432970300..000000000000
--- a/pkgs/development/ocaml-modules/tezos-rust-libs/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{ lib, stdenv, fetchFromGitLab, findlib, cargo, rustc, opaline }:
-
-stdenv.mkDerivation rec {
-  pname = "tezos-rust-libs";
-  version = "1.0";
-
-  src = fetchFromGitLab {
-    owner = "tezos";
-    repo = "tezos-rust-libs";
-    rev = "v${version}";
-    sha256 = "1ffkzbvb0ls4wk9205g3xh2c26cmwnl68x43gh6dm9z4xsic94v5";
-  };
-
-  buildInputs = [
-    findlib
-    cargo
-    rustc
-  ];
-
-  buildPhase = ''
-    mkdir .cargo
-    mv cargo-config .cargo/config
-    cargo build --target-dir target --release
-  '';
-
-  installPhase = ''
-    ${opaline}/bin/opaline -prefix $out -libdir $OCAMLFIND_DESTDIR/lib -name tezos-rust-libs
-  '';
-
-  doCheck = true;
-
-  meta = {
-    homepage = "https://gitlab.com/tezos/tezos-rust-libs";
-    description = "Tezos: all rust dependencies and their dependencies";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.ulrikstrid ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index be0b60596998..e7e84efa1cea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1974,6 +1974,8 @@ in
 
   tensorflow-lite = callPackage ../development/libraries/science/math/tensorflow-lite { };
 
+  tezos-rust-libs = callPackage ../development/libraries/tezos-rust-libs { };
+
   behdad-fonts = callPackage ../data/fonts/behdad-fonts { };
 
   bfetch = callPackage ../tools/misc/bfetch { };
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index aa1b3b24a119..e1721daa59f4 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1203,8 +1203,6 @@ let
 
     terminal_size = callPackage ../development/ocaml-modules/terminal_size { };
 
-    tezos-rust-libs = callPackage ../development/ocaml-modules/tezos-rust-libs { };
-
     toml = callPackage ../development/ocaml-modules/toml { };
 
     topkg = callPackage ../development/ocaml-modules/topkg { };
