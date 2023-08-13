From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] json2toml: init at 0.1.1
Date: Sun, 13 Aug 2023 17:00:16 +0000
Message-ID: <248945.patch.68b331a7773a@nixpkgs.nixlore.dev>
In-Reply-To: <248945@nixpkgs.nixlore.dev>
References: <248945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248945/commits/68b331a7773af9166b4cbd0ab2358305e43bff69
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/json2toml/default.nix         | 26 +++++++++++++++++++
 .../misc/json2toml/no-unstable-features.patch | 18 +++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 46 insertions(+)
 create mode 100644 pkgs/tools/misc/json2toml/default.nix
 create mode 100644 pkgs/tools/misc/json2toml/no-unstable-features.patch

diff --git a/pkgs/tools/misc/json2toml/default.nix b/pkgs/tools/misc/json2toml/default.nix
new file mode 100644
index 000000000000..922e56135495
--- /dev/null
+++ b/pkgs/tools/misc/json2toml/default.nix
@@ -0,0 +1,26 @@
+{ lib
+, rustPlatform
+, fetchCrate
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "json2toml";
+  version = "0.1.1";
+
+  src = fetchCrate {
+    inherit pname version;
+    hash = "sha256-Zmb3Z5n+qUPMUXXntiXweQKjk2TeZIvcFr6yGuC2AX4=";
+  };
+
+  patches = [
+    ./no-unstable-features.patch
+  ];
+
+  cargoHash = "sha256-x1al3IsYOn4PGYA70CgqypwxF5QiX6+zgURaD9Z7CEw=";
+
+  meta = with lib; {
+    homepage = "https://github.com/voidei/json2toml";
+    description = "A simple CLI tool that converts json files to toml files.";
+    license = licenses.mit;
+    maintainers = with maintainers; [ infinisil ];
+  };
+}
diff --git a/pkgs/tools/misc/json2toml/no-unstable-features.patch b/pkgs/tools/misc/json2toml/no-unstable-features.patch
new file mode 100644
index 000000000000..37f45a88785f
--- /dev/null
+++ b/pkgs/tools/misc/json2toml/no-unstable-features.patch
@@ -0,0 +1,18 @@
+diff --git a/src/main.rs b/src/main.rs
+index 050f5c43ae68..afeaac27d63b 100644
+--- a/src/main.rs
++++ b/src/main.rs
+@@ -1,4 +1,3 @@
+-#![feature(file_create_new)]
+ use std::{
+     fs::{self, File},
+     io::{prelude::*, BufRead, BufReader},
+@@ -48,7 +47,7 @@ fn main() -> Result<()> {
+         std::process::exit(0);
+     }
+ 
+-    let mut file = match File::create_new(&output_file) {
++    let mut file = match File::options().write(true).create_new(true).open(&output_file) {
+         Ok(file) => file,
+         Err(e) => {
+             println!("Error creating {output_file:?}! Exiting program!");
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6e36bbb19919..a71176137ebd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22096,6 +22096,8 @@ with pkgs;
 
   json2hcl = callPackage ../development/tools/json2hcl { };
 
+  json2toml = callPackage ../tools/misc/json2toml { };
+
   json2tsv = callPackage ../development/tools/json2tsv { };
 
   json2yaml = haskell.lib.compose.justStaticExecutables haskellPackages.json2yaml;
