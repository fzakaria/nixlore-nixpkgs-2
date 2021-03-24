From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] rust-cbindgen_latest: rename from rust-cbindgen_0_15; 0.15.0 -> 0.17.0
Date: Wed, 24 Mar 2021 17:48:52 +0000
Message-ID: <117496.patch.3274bf3ef302@nixpkgs.nixlore.dev>
In-Reply-To: <117496@nixpkgs.nixlore.dev>
References: <117496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117496/commits/3274bf3ef302e2ed2f3ebf17127c173a2081a385
X-GitHub-Login: periodic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/firefox/common.nix    |  6 +--
 pkgs/development/tools/rust/cbindgen/0_15.nix | 29 --------------
 pkgs/development/tools/rust/cbindgen/0_17.nix | 38 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 +-
 4 files changed, 43 insertions(+), 33 deletions(-)
 delete mode 100644 pkgs/development/tools/rust/cbindgen/0_15.nix
 create mode 100644 pkgs/development/tools/rust/cbindgen/0_17.nix

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index 40f89aa13fbb..beeaf4bad644 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -10,7 +10,7 @@
 , libvpx_1_8
 , icu67, libpng, jemalloc, glib
 , autoconf213, which, gnused, cargo, rustc, llvmPackages
-, rust-cbindgen, rust-cbindgen_0_15, nodejs, nasm, fetchpatch
+, rust-cbindgen, nodejs, nasm, fetchpatch
 , gnum4
 , debugBuild ? false
 
@@ -19,7 +19,7 @@
 ## backported libraries
 
 , nss_latest
-
+, rust-cbindgen_latest
 
 ## optional libraries
 
@@ -94,7 +94,7 @@ let
             else "/bin";
 
   nss_pkg = if lib.versionAtLeast ffversion "82" then nss_latest else nss_3_53;
-  rust-cbindgen_pkg = if lib.versionAtLeast ffversion "83" then rust-cbindgen_0_15 else rust-cbindgen;
+  rust-cbindgen_pkg = if lib.versionAtLeast ffversion "83" then rust-cbindgen_latest else rust-cbindgen;
 in
 
 stdenv.mkDerivation ({
diff --git a/pkgs/development/tools/rust/cbindgen/0_15.nix b/pkgs/development/tools/rust/cbindgen/0_15.nix
deleted file mode 100644
index dc04f4cb1123..000000000000
--- a/pkgs/development/tools/rust/cbindgen/0_15.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ stdenv, fetchFromGitHub, rustPlatform, Security }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "rust-cbindgen";
-  version = "0.15.0";
-
-  src = fetchFromGitHub {
-    owner = "eqrion";
-    repo = "cbindgen";
-    rev = "v${version}";
-    sha256 = "19bwllrajks286wl4zc5axgh4m9qqxdnc5024c30hyk0xnjffd0c";
-  };
-
-  cargoSha256 = "1lzzckzcgj496chbfd6lhwxcangv0krx8m5k2jwffnb9mfgac7hx";
-
-  buildInputs = stdenv.lib.optional stdenv.isDarwin Security;
-
-  checkFlags = [
-    # https://github.com/eqrion/cbindgen/issues/338
-    "--skip test_expand"
-  ];
-
-  meta = with stdenv.lib; {
-    description = "A project for generating C bindings from Rust code";
-    homepage = "https://github.com/eqrion/cbindgen";
-    license = licenses.mpl20;
-    maintainers = with maintainers; [ jtojnar andir ];
-  };
-}
diff --git a/pkgs/development/tools/rust/cbindgen/0_17.nix b/pkgs/development/tools/rust/cbindgen/0_17.nix
new file mode 100644
index 000000000000..da552600cdc2
--- /dev/null
+++ b/pkgs/development/tools/rust/cbindgen/0_17.nix
@@ -0,0 +1,38 @@
+{ lib, stdenv, fetchFromGitHub, rustPlatform, python3Packages, Security }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "rust-cbindgen";
+  version = "0.17.0";
+
+  src = fetchFromGitHub {
+    owner = "eqrion";
+    repo = "cbindgen";
+    rev = "v${version}";
+    sha256 = "1w9gf6fl1ncm2zlh0p29lislfsd35zd1mhns2mrxl2n734zavaqf";
+  };
+
+  cargoSha256 = "12jw1m842gzy0ma4drgmwk1jac663vysllfpl9cglr039j1sfsx2";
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
index 1f8c858b0db5..513ef8f15ac9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9693,10 +9693,11 @@ in
   rust-cbindgen = callPackage ../development/tools/rust/cbindgen {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
-  rust-cbindgen_0_15 = callPackage ../development/tools/rust/cbindgen/0_15.nix {
+  rust-cbindgen_latest = callPackage ../development/tools/rust/cbindgen/0_17.nix {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
+
   rustup = callPackage ../development/tools/rust/rustup {
     inherit (darwin.apple_sdk.frameworks) CoreServices Security;
   };
