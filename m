From: =?utf-8?q?Dani=C3=ABl_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildRustPackage: add update script
Date: Wed, 26 Aug 2020 12:36:41 +0000
Message-ID: <96366.patch.35bae9082596@nixpkgs.nixlore.dev>
In-Reply-To: <96366@nixpkgs.nixlore.dev>
References: <96366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96366/commits/35bae9082596903c82934e496f54c8ee147b2929
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update script looks up the derivation's pname on crates.io finds
the latest version of that crate.

Tested for me and a few other maintainers. Seems to reliably find
newer versions.
---
 maintainers/scripts/update-rust-crates | 15 +++++++++++++++
 pkgs/build-support/rust/default.nix    |  7 ++++++-
 pkgs/top-level/all-packages.nix        |  2 ++
 3 files changed, 23 insertions(+), 1 deletion(-)
 create mode 100755 maintainers/scripts/update-rust-crates

diff --git a/maintainers/scripts/update-rust-crates b/maintainers/scripts/update-rust-crates
new file mode 100755
index 000000000000..a651fa54bc01
--- /dev/null
+++ b/maintainers/scripts/update-rust-crates
@@ -0,0 +1,15 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p common-updater-scripts curl jq
+
+set -euf -o pipefail
+
+echo "args: '$@'"
+
+if [ $# -ne 1 ]; then
+   echo "Usage: $0 CRATE"
+   exit 1
+fi
+
+version="$(curl https://crates.io/api/v1/crates/$1 | jq -r '.crate.newest_version')"
+
+update-source-version $1 "$version"
diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
index c292b8ea4d43..b97c4d99be23 100644
--- a/pkgs/build-support/rust/default.nix
+++ b/pkgs/build-support/rust/default.nix
@@ -7,6 +7,7 @@
 , git
 , rust
 , rustc
+, update-rust-crates
 , windows
 }:
 
@@ -239,7 +240,11 @@ stdenv.mkDerivation (args // {
     runHook postInstall
   '';
 
-  passthru = { inherit cargoDeps; } // (args.passthru or {});
+  passthru = let
+    updatePassthru = if args ? pname then {
+      updateScript = [ update-rust-crates args.pname ];
+    } else {};
+  in { inherit cargoDeps; } // updatePassthru // (args.passthru or {});
 
   meta = {
     # default to Rust's platforms
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cae903b5ba42..2f25c178e8b8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -96,6 +96,8 @@ in
 
   nix-update-script = callPackage ../common-updater/nix-update.nix { };
 
+  update-rust-crates = ../../maintainers/scripts/update-rust-crates;
+
   ### Push NixOS tests inside the fixed point
 
   nixosTests = import ../../nixos/tests/all-tests.nix {
