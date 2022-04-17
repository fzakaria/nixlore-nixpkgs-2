From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "rustfmt: actually fix the failing test"
Date: Sun, 17 Apr 2022 07:50:24 +0000
Message-ID: <169023.patch.9574ef6d742e@nixpkgs.nixlore.dev>
In-Reply-To: <169023@nixpkgs.nixlore.dev>
References: <169023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169023/commits/9574ef6d742e54ce7586796b92b3532080da8e0a
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 6eb00a41a0850e10e6a12021332a147dd97578a5.

fixed in 1.60.0
---
 .../compilers/rust/rustfmt-fix-self-tests.patch     | 13 -------------
 pkgs/development/compilers/rust/rustfmt.nix         |  3 ---
 2 files changed, 16 deletions(-)
 delete mode 100644 pkgs/development/compilers/rust/rustfmt-fix-self-tests.patch

diff --git a/pkgs/development/compilers/rust/rustfmt-fix-self-tests.patch b/pkgs/development/compilers/rust/rustfmt-fix-self-tests.patch
deleted file mode 100644
index b60332daef44..000000000000
--- a/pkgs/development/compilers/rust/rustfmt-fix-self-tests.patch
+++ /dev/null
@@ -1,13 +0,0 @@
---- a/src/tools/rustfmt/src/ignore_path.rs
-+++ b/src/tools/rustfmt/src/ignore_path.rs
-@@ -37,9 +37,9 @@
-     #[nightly_only_test]
-     #[test]
-     fn test_ignore_path_set() {
--        use std::path::{Path, PathBuf};
-         use crate::config::{Config, FileName};
-         use crate::ignore_path::IgnorePathSet;
-+        use std::path::{Path, PathBuf};
- 
-         let config =
-             Config::from_toml(r#"ignore = ["foo.rs", "bar_dir/*"]"#, Path::new("")).unwrap();
diff --git a/pkgs/development/compilers/rust/rustfmt.nix b/pkgs/development/compilers/rust/rustfmt.nix
index 5916b6c07fb5..2c2a14460931 100644
--- a/pkgs/development/compilers/rust/rustfmt.nix
+++ b/pkgs/development/compilers/rust/rustfmt.nix
@@ -21,9 +21,6 @@ rustPlatform.buildRustPackage rec {
   CFG_RELEASE = rustPlatform.rust.rustc.version;
   CFG_RELEASE_CHANNEL = if asNightly then "nightly" else "stable";
 
-  # FIXME: seems fixed upstream, remove after the next update
-  patches = [ ./rustfmt-fix-self-tests.patch ];
-
   meta = with lib; {
     description = "A tool for formatting Rust code according to style guidelines";
     homepage = "https://github.com/rust-lang-nursery/rustfmt";
