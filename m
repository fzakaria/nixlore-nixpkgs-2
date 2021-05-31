From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rust-cbindgen_latest: 0.17.0 -> 0.19.0
Date: Mon, 31 May 2021 23:21:25 +0000
Message-ID: <125136.patch.9c1f1efc2ff7@nixpkgs.nixlore.dev>
In-Reply-To: <125136@nixpkgs.nixlore.dev>
References: <125136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125136/commits/9c1f1efc2ff7c1e1658d69d12013457fe8e3b65a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cbindgen/0_17.nix | 38 -------------------
 .../tools/rust/cbindgen/latest.nix            | 38 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 39 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/development/tools/rust/cbindgen/0_17.nix
 create mode 100644 pkgs/development/tools/rust/cbindgen/latest.nix

diff --git a/pkgs/development/tools/rust/cbindgen/0_17.nix b/pkgs/development/tools/rust/cbindgen/0_17.nix
deleted file mode 100644
index da552600cdc2..000000000000
--- a/pkgs/development/tools/rust/cbindgen/0_17.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, rustPlatform, python3Packages, Security }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "rust-cbindgen";
-  version = "0.17.0";
-
-  src = fetchFromGitHub {
-    owner = "eqrion";
-    repo = "cbindgen";
-    rev = "v${version}";
-    sha256 = "1w9gf6fl1ncm2zlh0p29lislfsd35zd1mhns2mrxl2n734zavaqf";
-  };
-
-  cargoSha256 = "12jw1m842gzy0ma4drgmwk1jac663vysllfpl9cglr039j1sfsx2";
-
-  buildInputs = lib.optional stdenv.isDarwin Security;
-
-  checkInputs = [
-    python3Packages.cython
-  ];
-
-  checkFlags = [
-    # Disable tests that require rust unstable features
-    # https://github.com/eqrion/cbindgen/issues/338
-    "--skip test_expand"
-    "--skip test_bitfield"
-    "--skip lib_default_uses_debug_build"
-    "--skip lib_explicit_debug_build"
-    "--skip lib_explicit_release_build"
-  ];
-
-  meta = with lib; {
-    description = "A project for generating C bindings from Rust code";
-    homepage = "https://github.com/eqrion/cbindgen";
-    license = licenses.mpl20;
-    maintainers = with maintainers; [ jtojnar ];
-  };
-}
diff --git a/pkgs/development/tools/rust/cbindgen/latest.nix b/pkgs/development/tools/rust/cbindgen/latest.nix
new file mode 100644
index 000000000000..9f9e717a903c
--- /dev/null
+++ b/pkgs/development/tools/rust/cbindgen/latest.nix
@@ -0,0 +1,38 @@
+{ lib, stdenv, fetchFromGitHub, rustPlatform, python3Packages, Security }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "rust-cbindgen";
+  version = "0.19.0";
+
+  src = fetchFromGitHub {
+    owner = "eqrion";
+    repo = "cbindgen";
+    rev = "v${version}";
+    sha256 = "0753dklr5lm1dmk6hy5khh8k3xyr5srfsq11l07685h71j7z0r00";
+  };
+
+  cargoSha256 = "05v33s6hvi2y8x0v5fw0byxlw8yrn1sq1hma2yh6p1d0j5gm6zx7";
+
+  buildInputs = lib.optional stdenv.isDarwin Security;
+
+  checkInputs = [
+    python3Packages.cython
+  ];
+
+  checkFlags = [
+    # Disable tests that require rust unstable features
+    # https://github.com/eqrion/cbindgen/issues/338
+    "--skip test_expand"
+    "--skip test_bitfield"
+    "--skip lib_default_uses_debug_build"
+    "--skip lib_explicit_debug_build"
+    "--skip lib_explicit_release_build"
+  ];
+
+  meta = with lib; {
+    description = "A project for generating C bindings from Rust code";
+    homepage = "https://github.com/eqrion/cbindgen";
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ jtojnar ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 594e470ae172..174e2dbdbb71 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9727,7 +9727,7 @@ in
   rust-cbindgen = callPackage ../development/tools/rust/cbindgen {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
-  rust-cbindgen_latest = callPackage ../development/tools/rust/cbindgen/0_17.nix {
+  rust-cbindgen_latest = callPackage ../development/tools/rust/cbindgen/latest.nix {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
