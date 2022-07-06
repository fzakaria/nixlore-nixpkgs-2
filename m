From: "Farseen" <github@itsfarseen.anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Rust docs: Compiling a single workspace member
Date: Wed, 06 Jul 2022 07:28:35 +0000
Message-ID: <180322.patch.8daba19ed716@nixpkgs.nixlore.dev>
In-Reply-To: <180322@nixpkgs.nixlore.dev>
References: <180322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180322/commits/8daba19ed71691c90904fdee82ef49ed7c70fbdc
X-GitHub-Login: itsfarseen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Motivation: https://discourse.nixos.org/t/using-buildrustcrate-to-build-a-project-within-a-cargo-workspace/15672/10
---
 doc/languages-frameworks/rust.section.md | 30 ++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
index e19783e29e6a..ecadea8f8999 100644
--- a/doc/languages-frameworks/rust.section.md
+++ b/doc/languages-frameworks/rust.section.md
@@ -213,6 +213,36 @@ rustPlatform.buildRustPackage rec {
 }
 ```
 
+### Cargo Workspaces {#workspaces}
+
+If your project uses cargo workspaces, and if you wish to compile only one of the crates in the workspace,
+use the `buildAndTestSubdir` option of `buildRustPackage`.
+
+Example:
+
+If you want to build the `bar/baz` workspace member only:
+
+```toml
+# myproject/Cargo.toml
+[workspace]
+members = [
+  "foo",
+  "bar/baz",
+]
+```
+
+```nix
+rustPlatform.buildRustPackage rec {
+  pname = "myproject";
+  version = "1.0.0";
+
+  buildAndTestSubdir = "bar/baz";
+  
+  # ...
+}
+```
+
+
 ### Cross compilation {#cross-compilation}
 
 By default, Rust packages are compiled for the host platform, just like any
