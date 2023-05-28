From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustPlatform.importCargoLock: use fetchCrate
Date: Sun, 28 May 2023 17:22:47 +0000
Message-ID: <234650.patch.064d2ce82b73@nixpkgs.nixlore.dev>
In-Reply-To: <234650@nixpkgs.nixlore.dev>
References: <234650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234650/commits/064d2ce82b7328c840abfd428462b19479351bae
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/import-cargo-lock.nix | 30 ++++++++-----------
 1 file changed, 13 insertions(+), 17 deletions(-)

diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
index c17b0e41cca8..5c227c800f3f 100644
--- a/pkgs/build-support/rust/import-cargo-lock.nix
+++ b/pkgs/build-support/rust/import-cargo-lock.nix
@@ -1,4 +1,4 @@
-{ fetchgit, fetchurl, lib, writers, python3Packages, runCommand, cargo, jq }:
+{ lib, fetchgit, fetchCrate, writers, python3Packages, runCommand, cargo, jq }:
 
 {
   # Cargo lock file
@@ -87,21 +87,6 @@ let
       value = hash;
     }) outputHashes;
 
-  # We can't use the existing fetchCrate function, since it uses a
-  # recursive hash of the unpacked crate.
-  fetchCrate = pkg: downloadUrl:
-    let
-      checksum = pkg.checksum or parsedLockFile.metadata."checksum ${pkg.name} ${pkg.version} (${pkg.source})";
-    in
-    assert lib.assertMsg (checksum != null) ''
-      Package ${pkg.name} does not have a checksum.
-    '';
-    fetchurl {
-      name = "crate-${pkg.name}-${pkg.version}.tar.gz";
-      url = "${downloadUrl}/${pkg.name}/${pkg.version}/download";
-      sha256 = checksum;
-    };
-
   registries = {
     "https://github.com/rust-lang/crates.io-index" = "https://crates.io/api/v1/crates";
   } // extraRegistries;
@@ -119,7 +104,18 @@ let
     in
       if lib.hasPrefix "registry+" pkg.source && builtins.hasAttr registryIndexUrl registries then
       let
-        crateTarball = fetchCrate pkg registries.${registryIndexUrl};
+        checksum = pkg.checksum or parsedLockFile.metadata."checksum ${pkg.name} ${pkg.version} (${pkg.source})";
+        crateTarball =
+          assert lib.assertMsg (checksum != null) ''
+            Package ${pkg.name} does not have a checksum.
+          '';
+          fetchCrate {
+            pname = pkg.name;
+            inherit (pkg) version;
+            registryDl = registries.${registryIndexUrl};
+            sha256 = checksum;
+            unpack = false;
+          };
       in runCommand "${pkg.name}-${pkg.version}" {} ''
         mkdir $out
         tar xf "${crateTarball}" -C $out --strip-components=1
