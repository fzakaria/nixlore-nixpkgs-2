From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python-cryptography: fix cross
Date: Fri, 14 Apr 2023 06:52:14 +0000
Message-ID: <226120.patch.6df8dea55202@nixpkgs.nixlore.dev>
In-Reply-To: <226120@nixpkgs.nixlore.dev>
References: <226120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226120/commits/6df8dea552026340b252f29a9dd3ef01048854d1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- setuptools-rust and rustPlatform.cargoSetupHook has been moved
  from nativeBuildInputs to buildInputs.

- rustPlatform seems to interfere with splicing, so rustc
  and cargo are now top-level parameters in order to facilitate that.

- Two environment variables need to be passed explicitly:

  - CARGO_BUILD_TARGET because otherwise the final link step
    attempts to use the hostPlatform linker

  - PYO3_CROSS_LIB_DIR because without it pyo3 throws a fit.
---
 .../python-modules/cryptography/default.nix   | 26 +++++++++++++++----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
index ba2407923f33..842b1554cc1f 100644
--- a/pkgs/development/python-modules/cryptography/default.nix
+++ b/pkgs/development/python-modules/cryptography/default.nix
@@ -21,6 +21,11 @@
 , py
 , pytz
 , hypothesis
+, buildPackages
+, rust
+, cargo
+, rustc
+, python3
 }:
 
 let
@@ -46,15 +51,26 @@ buildPythonPackage rec {
 
   cargoRoot = "src/rust";
 
+  env = {
+    PYO3_CROSS_LIB_DIR = "${python3}/lib/";
+    CARGO_BUILD_TARGET = "${rust.toRustTargetSpec stdenv.hostPlatform}";
+  };
+
   nativeBuildInputs = lib.optionals (!isPyPy) [
     cffi
   ] ++ [
-    rustPlatform.cargoSetupHook
-    setuptools-rust
-  ] ++ (with rustPlatform; [ rust.cargo rust.rustc ]);
+    cargo
+    rustc
+  ];
 
-  buildInputs = [ openssl ]
-    ++ lib.optionals stdenv.isDarwin [ Security libiconv ];
+  buildInputs = [
+    openssl
+    setuptools-rust
+    rustPlatform.cargoSetupHook
+  ] ++ lib.optionals stdenv.isDarwin [
+    Security
+    libiconv
+  ];
 
   propagatedBuildInputs = lib.optionals (!isPyPy) [
     cffi
