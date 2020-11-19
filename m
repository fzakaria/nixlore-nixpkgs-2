From: "Stefan Junker" <mail@stefanjunker.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchCargoTarball: support vendoring extra manifests
Date: Thu, 19 Nov 2020 14:19:58 +0000
Message-ID: <104281.patch.162971c2819b@nixpkgs.nixlore.dev>
In-Reply-To: <104281@nixpkgs.nixlore.dev>
References: <104281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104281/commits/162971c2819b87a448c97213edbdf113fd338926
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is helpful in a situation where not all crates in the given
repository are listed in the toplevel Cargo.toml but are required during
the build-process.
---
 doc/languages-frameworks/rust.section.md      | 18 ++++++++++++++++++
 pkgs/build-support/rust/fetchCargoTarball.nix |  6 +++++-
 2 files changed, 23 insertions(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
index 400f39c345cd..6d0ddcb12f06 100644
--- a/doc/languages-frameworks/rust.section.md
+++ b/doc/languages-frameworks/rust.section.md
@@ -170,6 +170,24 @@ rustPlatform.buildRustPackage rec {
 }
 ```
 
+### Vendoring dependencies for nested crates that aren't referenced in a workspace
+The following example shows how to pass a list of additional manifest paths for vendoring.
+This list translates to several `--sync=$path` arguments passed to `cargo-vendor`.
+
+```nix
+{ rustPlatform, ... }:
+
+rustPlatform.buildRustPackage  {
+    (...)
+
+    depsExtraArgs = {
+      cargoExtraManifests = [ "path/to/nested/Cargo.toml" ];
+    };
+
+    (...)
+}
+```
+
 ## Compiling Rust crates using Nix instead of Cargo
 
 ### Simple operation
diff --git a/pkgs/build-support/rust/fetchCargoTarball.nix b/pkgs/build-support/rust/fetchCargoTarball.nix
index dff5d99da9eb..108501413cc6 100644
--- a/pkgs/build-support/rust/fetchCargoTarball.nix
+++ b/pkgs/build-support/rust/fetchCargoTarball.nix
@@ -24,8 +24,12 @@ in
 , sourceRoot
 , sha256
 , cargoUpdateHook ? ""
+, cargoExtraManifests ? []
 , ...
 } @ args:
+let
+  cargoSyncArgs = builtins.concatStringsSep " " (builtins.map (manifest: "--sync=" + manifest) cargoExtraManifests);
+in
 stdenv.mkDerivation ({
   name = "${name}-vendor.tar.gz";
   nativeBuildInputs = [ cacert git cargo-vendor-normalise cargo ];
@@ -55,7 +59,7 @@ stdenv.mkDerivation ({
 
     ${cargoUpdateHook}
 
-    cargo vendor $name | cargo-vendor-normalise > $CARGO_CONFIG
+    cargo vendor ${cargoSyncArgs} $name | cargo-vendor-normalise > $CARGO_CONFIG
 
     # Add the Cargo.lock to allow hash invalidation
     cp Cargo.lock.orig $name/Cargo.lock
