From: "Alexandre Iooss" <erdnaxe@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-nextest: fix tests
Date: Sun, 06 Nov 2022 09:22:58 +0000
Message-ID: <199829.patch.c6d9c461b2c7@nixpkgs.nixlore.dev>
In-Reply-To: <199829@nixpkgs.nixlore.dev>
References: <199829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199829/commits/c6d9c461b2c7fe09b9c6932fe26e07dc3ee7bc10
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/rust/cargo-nextest/default.nix      | 21 ++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/rust/cargo-nextest/default.nix b/pkgs/development/tools/rust/cargo-nextest/default.nix
index fb6e0d4f5f23..89cf25b39e1f 100644
--- a/pkgs/development/tools/rust/cargo-nextest/default.nix
+++ b/pkgs/development/tools/rust/cargo-nextest/default.nix
@@ -1,4 +1,4 @@
-{ lib, rustPlatform, fetchFromGitHub, stdenv, Security }:
+{ lib, rustPlatform, fetchFromGitHub, fetchpatch, stdenv, Security }:
 
 rustPlatform.buildRustPackage rec {
   pname = "cargo-nextest";
@@ -11,6 +11,21 @@ rustPlatform.buildRustPackage rec {
     sha256 = "sha256-7Ujm5xqgyw4/P/XBZKh9yE9sWz9n+WmZbGdmif9oK+w=";
   };
 
+  patches = [
+    # Update uuid version in fixtures to match nextest
+    (fetchpatch {
+      name = "update-uuid-version-nextest-tests.patch";
+      url = "https://github.com/nextest-rs/nextest/commit/c5d9c527b84f69555bb8e1d036e5bbb41424cd9f.diff";
+      hash = "sha256-Z/wkK3wPJW+uNwGVtVAxTzK/fuvJ+N0Ch/ov1sndXO8=";
+    })
+    # Remove a warning about double license declaration
+    (fetchpatch {
+      name = "remove-warning-license.patch";
+      url = "https://github.com/nextest-rs/nextest/commit/126ad4d2590400e5dcb752d7994202d9642b1648.diff";
+      hash = "sha256-jo7KYNfsXqYIoUuOx/1M1IjVfNuWrOnRgsLJbhY3dUw=";
+    })
+  ];
+
   cargoSha256 = "sha256-S46W+6+FyjI8BrdedDCzHHK+j3EyofQ9u8Ut1yr1/TI=";
 
   buildInputs = lib.optionals stdenv.isDarwin [ Security ];
@@ -18,6 +33,10 @@ rustPlatform.buildRustPackage rec {
   cargoBuildFlags = [ "-p" "cargo-nextest" ];
   cargoTestFlags = [ "-p" "cargo-nextest" ];
 
+  checkFlags = [
+    "--skip=test_run_from_archive"
+  ];
+
   meta = with lib; {
     description = "Next-generation test runner for Rust projects";
     homepage = "https://github.com/nextest-rs/nextest";
