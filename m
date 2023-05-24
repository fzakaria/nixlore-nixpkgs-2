From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] makeRustPlatform: don't ignore unknown arguments
Date: Wed, 24 May 2023 10:01:17 +0000
Message-ID: <233784.patch.24cec5591600@nixpkgs.nixlore.dev>
In-Reply-To: <233784@nixpkgs.nixlore.dev>
References: <233784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233784/commits/24cec5591600c8450535e8895f8034b15be0cc78
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This helps to make it clear what is going on in makeRustPlatform,
which is difficult enough to understand as it is.
---
 pkgs/development/compilers/rust/default.nix          | 12 +++++++++---
 .../compilers/rust/make-rust-platform.nix            |  1 -
 2 files changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/rust/default.nix b/pkgs/development/compilers/rust/default.nix
index 0324aca1e4ec..223666cec55b 100644
--- a/pkgs/development/compilers/rust/default.nix
+++ b/pkgs/development/compilers/rust/default.nix
@@ -53,12 +53,16 @@ in
       bootstrapRustPackages = self.buildRustPackages.overrideScope' (_: _:
         lib.optionalAttrs (stdenv.buildPlatform == stdenv.hostPlatform)
           (selectRustPackage buildPackages).packages.prebuilt);
-      bootRustPlatform = makeRustPlatform bootstrapRustPackages;
+      bootRustPlatform = makeRustPlatform {
+        inherit (bootstrapRustPackages) cargo rustc;
+      };
     in {
       # Packages suitable for build-time, e.g. `build.rs`-type stuff.
       buildRustPackages = (selectRustPackage buildPackages).packages.stable;
       # Analogous to stdenv
-      rustPlatform = makeRustPlatform self.buildRustPackages;
+      rustPlatform = makeRustPlatform {
+        inherit (self.buildRustPackages) cargo rustc;
+      };
       rustc = self.callPackage ./rustc.nix ({
         version = rustcVersion;
         sha256 = rustcSha256;
@@ -90,7 +94,9 @@ in
         # We want to use self, not buildRustPackages, so that
         # buildPackages.clippy uses the cross compiler and supports
         # linting for the target platform.
-        rustPlatform = makeRustPlatform self;
+        rustPlatform = makeRustPlatform {
+          inherit (self) cargo rustc;
+        };
         inherit Security;
       };
     });
diff --git a/pkgs/development/compilers/rust/make-rust-platform.nix b/pkgs/development/compilers/rust/make-rust-platform.nix
index e22cb6d594af..1bca8853ba83 100644
--- a/pkgs/development/compilers/rust/make-rust-platform.nix
+++ b/pkgs/development/compilers/rust/make-rust-platform.nix
@@ -4,7 +4,6 @@
 , cargo
 , cargo-auditable ? prev.cargo-auditable
 , stdenv ? prev.stdenv
-, ...
 }:
 
 rec {
