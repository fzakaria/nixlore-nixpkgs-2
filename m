From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] ocamlPackages.tezos-rust-libs: init at 1.0
Date: Wed, 07 Jul 2021 07:13:06 +0000
Message-ID: <129509.patch.4bf137da67af@nixpkgs.nixlore.dev>
In-Reply-To: <129509@nixpkgs.nixlore.dev>
References: <129509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129509/commits/4bf137da67af792645d36c7d33b2be15bb7eb529
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/tezos-rust-libs/default.nix | 38 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/tezos-rust-libs/default.nix

diff --git a/pkgs/development/ocaml-modules/tezos-rust-libs/default.nix b/pkgs/development/ocaml-modules/tezos-rust-libs/default.nix
new file mode 100644
index 000000000000..509432970300
--- /dev/null
+++ b/pkgs/development/ocaml-modules/tezos-rust-libs/default.nix
@@ -0,0 +1,38 @@
+{ lib, stdenv, fetchFromGitLab, findlib, cargo, rustc, opaline }:
+
+stdenv.mkDerivation rec {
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
+  buildInputs = [
+    findlib
+    cargo
+    rustc
+  ];
+
+  buildPhase = ''
+    mkdir .cargo
+    mv cargo-config .cargo/config
+    cargo build --target-dir target --release
+  '';
+
+  installPhase = ''
+    ${opaline}/bin/opaline -prefix $out -libdir $OCAMLFIND_DESTDIR/lib -name tezos-rust-libs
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
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 7451dac0bb99..3bf7b5d73611 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1201,6 +1201,8 @@ let
 
     terminal_size = callPackage ../development/ocaml-modules/terminal_size { };
 
+    tezos-rust-libs = callPackage ../development/ocaml-modules/tezos-rust-libs { };
+
     toml = callPackage ../development/ocaml-modules/toml { };
 
     topkg = callPackage ../development/ocaml-modules/topkg { };
