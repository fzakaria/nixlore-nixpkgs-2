From: "samoht9277" <totobighouse@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] added cairo-lang custom package
Date: Wed, 28 Jun 2023 19:38:07 +0000
Message-ID: <240400.patch.17565ba6abd4@nixpkgs.nixlore.dev>
In-Reply-To: <240400@nixpkgs.nixlore.dev>
References: <240400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240400/commits/17565ba6abd4c8965187051912ea27c763d3af0a
X-GitHub-Login: samoht9277
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/cairo-lang/default.nix          |  8 ++++
 .../compilers/cairo-lang/derivation.nix       | 46 +++++++++++++++++++
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/compilers/cairo-lang/default.nix
 create mode 100644 pkgs/development/compilers/cairo-lang/derivation.nix

diff --git a/pkgs/development/compilers/cairo-lang/default.nix b/pkgs/development/compilers/cairo-lang/default.nix
new file mode 100644
index 000000000000..2eb7a7af07bf
--- /dev/null
+++ b/pkgs/development/compilers/cairo-lang/default.nix
@@ -0,0 +1,8 @@
+{ pkgs ? import <nixpkgs> {} }:
+pkgs.mkShell {
+    name = "cairo-lang";
+    shellHook = ''
+      nix-build derivation.nix
+      PATH=$PATH:$(readlink -f ./result)/bin/
+    '';
+}
diff --git a/pkgs/development/compilers/cairo-lang/derivation.nix b/pkgs/development/compilers/cairo-lang/derivation.nix
new file mode 100644
index 000000000000..e03b926c9b2e
--- /dev/null
+++ b/pkgs/development/compilers/cairo-lang/derivation.nix
@@ -0,0 +1,46 @@
+with import <nixpkgs> {};
+#{ lib, stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  pname = "cairo-lang";
+  version = "2.0.0-rc4";
+
+  src = fetchurl {
+    url = "https://github.com/starkware-libs/cairo/archive/refs/tags/v${version}.tar.gz";
+    sha256 = "e3dd3ce3f9ab5b69c44d01b13777d92516dcd830efb6a3d2cd46915d4f03e8a9";
+  };
+
+  buildInputs = [git rustup gcc libiconv];
+
+  configurePhase = ''
+    export HOME=$(pwd)
+    rustup override set stable
+    rustup update
+  '';
+
+  buildPhase = ''
+    export HOME=$(pwd)
+    cargo build --all --release --manifest-path ./Cargo.toml
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin/
+
+    mv "./target/release/cairo-compile" $out/bin/
+    mv "./target/release/cairo-format" $out/bin/
+    mv "./target/release/cairo-language-server" $out/bin/
+    mv "./target/release/cairo-run" $out/bin/
+    mv "./target/release/cairo-test" $out/bin/
+    mv "./target/release/sierra-compile" $out/bin/
+    mv "./target/release/starknet-compile" $out/bin/
+    mv "./target/release/starknet-sierra-compile" $out/bin/
+  '';
+
+  meta = with lib; {
+    description = "Cairo language instalation";
+    homepage = "https://cairo-by-example.com/";
+    sourceProvenance = with sourceTypes; [ fromSource ];
+    license = licenses.mit;
+    maintainers = with maintainers; [ samoht9277 ];
+  };
+}
