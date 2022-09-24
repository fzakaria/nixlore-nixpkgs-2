From: "Danielle Lancashire" <dani@builds.terrible.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spin-framework: init at 0.5.0
Date: Sat, 24 Sep 2022 10:31:21 +0000
Message-ID: <192749.patch.28fe981265ca@nixpkgs.nixlore.dev>
In-Reply-To: <192749@nixpkgs.nixlore.dev>
References: <192749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192749/commits/28fe981265ca706d452516a66fee48e821506738
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../web/spin-framework/build.patch            | 54 +++++++++++++++++++
 .../web/spin-framework/default.nix            | 37 +++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 3 files changed, 95 insertions(+)
 create mode 100644 pkgs/development/web/spin-framework/build.patch
 create mode 100644 pkgs/development/web/spin-framework/default.nix

diff --git a/pkgs/development/web/spin-framework/build.patch b/pkgs/development/web/spin-framework/build.patch
new file mode 100644
index 000000000000..02c2cd5f6a94
--- /dev/null
+++ b/pkgs/development/web/spin-framework/build.patch
@@ -0,0 +1,54 @@
+diff --git a/build.rs b/build.rs
+index b65cdc7..0fe012d 100644
+--- a/build.rs
++++ b/build.rs
+@@ -12,6 +12,15 @@ const RUST_HTTP_INTEGRATION_ENV_TEST: &str = "tests/http/headers-env-routes-test
+ fn main() {
+     println!("cargo:rerun-if-changed=build.rs");
+ 
++    let mut config = vergen::Config::default();
++    *config.git_mut().sha_kind_mut() = vergen::ShaKind::Short;
++    *config.git_mut().commit_timestamp_kind_mut() = vergen::TimestampKind::DateOnly;
++    vergen::vergen(config).expect("failed to extract build information");
++
++    if !has_rustup() {
++        process::exit(0);
++    }
++
+     if !has_wasm32_wasi_target() {
+         // Current toolchain: e.g. "stable-x86_64-pc-windows-msvc", "1.60-x86_64-pc-windows-msvc"
+         let current_toolchain = std::env::var("RUSTUP_TOOLCHAIN").unwrap();
+@@ -52,11 +61,6 @@ error: the `wasm32-wasi` target is not installed
+ 
+     cargo_build(RUST_HTTP_INTEGRATION_TEST);
+     cargo_build(RUST_HTTP_INTEGRATION_ENV_TEST);
+-
+-    let mut config = vergen::Config::default();
+-    *config.git_mut().sha_kind_mut() = vergen::ShaKind::Short;
+-    *config.git_mut().commit_timestamp_kind_mut() = vergen::TimestampKind::DateOnly;
+-    vergen::vergen(config).expect("failed to extract build information");
+ }
+ 
+ fn build_wasm_test_program(name: &'static str, root: &'static str) {
+@@ -66,6 +70,13 @@ fn build_wasm_test_program(name: &'static str, root: &'static str) {
+         .build();
+ }
+ 
++fn has_rustup() -> bool {
++    match Command::new("rustup").spawn() {
++        Ok(_) => true,
++        Err(_e) => false,
++    }
++}
++
+ fn has_wasm32_wasi_target() -> bool {
+     let output = run(vec!["rustup", "target", "list", "--installed"], None, None);
+     let output = std::str::from_utf8(&output.stdout).unwrap();
+@@ -129,6 +140,6 @@ fn get_os_process() -> String {
+     if cfg!(target_os = "windows") {
+         String::from("powershell.exe")
+     } else {
+-        String::from("/bin/bash")
++        String::from("bash")
+     }
+ }
diff --git a/pkgs/development/web/spin-framework/default.nix b/pkgs/development/web/spin-framework/default.nix
new file mode 100644
index 000000000000..161ee897a2d9
--- /dev/null
+++ b/pkgs/development/web/spin-framework/default.nix
@@ -0,0 +1,37 @@
+{ lib, rustPlatform, fetchFromGitHub, pkgs, stdenv, Security }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "spin-framework";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "fermyon";
+    repo = "spin";
+    rev = "v${version}";
+    sha256 = "sha256-UJiUXzbdvntzsIZ6bB69tiLR++S4I37f1+lcK1jqWxA=";
+    leaveDotGit = true; # let vergen populate its various env vars
+  };
+
+  doCheck = false;
+
+  patches = [
+    # build.rs requires rustup by default as it validates your system has a wasm
+    # target installed and then does some rudimentary building as a test of the
+    # system. We can't do that in a nix build environment, so patch that out
+    # without breaking vergen.
+    ./build.patch
+  ];
+
+  nativeBuildInputs = with pkgs; [ pkg-config ] ++ lib.optional stdenv.isDarwin Security;
+  buildInputs = with pkgs; [ openssl_3 ];
+
+  cargoSha256 = "sha256-534zlEkea4wEwtcQ9N7dufyc738oKIWRlmxkz32K4S0=";
+
+  meta = with lib; {
+    description = "Spin is an open source framework for building and running fast, secure, and composable cloud microservices with WebAssembly";
+    homepage = "https://spin.fermyon.dev/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ endocrimes ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 194ed0d59d7f..c5bd1af1ab44 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16970,6 +16970,10 @@ with pkgs;
 
   spin = callPackage ../development/tools/analysis/spin { };
 
+  spin-framework = callPackage ../development/web/spin-framework {
+    inherit (darwin.apple_sdk.frameworks) Security;
+  };
+
   spirv-headers = callPackage ../development/libraries/spirv-headers { };
   spirv-tools = callPackage ../development/tools/spirv-tools { };
 
