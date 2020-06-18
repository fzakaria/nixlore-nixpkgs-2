From: "oxalica" <oxalicc@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rust-analyzer: fix version display
Date: Thu, 18 Jun 2020 12:47:04 +0000
Message-ID: <90976.patch.d34dea0402a5@nixpkgs.nixlore.dev>
In-Reply-To: <90976@nixpkgs.nixlore.dev>
References: <90976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90976/commits/d34dea0402a5e3dce3e86b128ae12987df73d5e2
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/rust/rust-analyzer/generic.nix        |  3 +++
 .../rust/rust-analyzer/read-rev-from-env.patch  | 17 +++++++++++++++++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/development/tools/rust/rust-analyzer/read-rev-from-env.patch

diff --git a/pkgs/development/tools/rust/rust-analyzer/generic.nix b/pkgs/development/tools/rust/rust-analyzer/generic.nix
index ae6ad80cdd9a..eccfd5cf5d3c 100644
--- a/pkgs/development/tools/rust/rust-analyzer/generic.nix
+++ b/pkgs/development/tools/rust/rust-analyzer/generic.nix
@@ -15,6 +15,9 @@ rustPlatform.buildRustPackage {
     inherit rev sha256;
   };
 
+  patches = [ ./read-rev-from-env.patch ];
+  REV = rev;
+
   buildAndTestSubdir = "crates/rust-analyzer";
 
   cargoBuildFlags = lib.optional useJemalloc "--features=jemalloc";
diff --git a/pkgs/development/tools/rust/rust-analyzer/read-rev-from-env.patch b/pkgs/development/tools/rust/rust-analyzer/read-rev-from-env.patch
new file mode 100644
index 000000000000..fc3093ec64d0
--- /dev/null
+++ b/pkgs/development/tools/rust/rust-analyzer/read-rev-from-env.patch
@@ -0,0 +1,17 @@
+--- a/crates/rust-analyzer/build.rs
++++ b/crates/rust-analyzer/build.rs
+@@ -5,11 +5,13 @@ use std::{env, path::PathBuf, process::Command};
+ fn main() {
+     set_rerun();
+ 
+-    let rev = rev().unwrap_or_else(|| "???????".to_string());
++    let rev = env::var("REV").ok().or(rev()).unwrap_or_else(|| "???????".to_string());
+     println!("cargo:rustc-env=REV={}", rev)
+ }
+ 
+ fn set_rerun() {
++    println!("cargo:rerun-if-env-changed=REV");
++
+     let mut manifest_dir = PathBuf::from(
+         env::var("CARGO_MANIFEST_DIR").expect("`CARGO_MANIFEST_DIR` is always set by cargo."),
+     );
