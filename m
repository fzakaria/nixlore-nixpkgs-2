From: "Stefan Junker" <mail@stefanjunker.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rust/import-cargo-lock: hopefully make nested crate test work on macos
Date: Sat, 23 Oct 2021 23:43:42 +0000
Message-ID: <142699.patch.445510ed6997@nixpkgs.nixlore.dev>
In-Reply-To: <142699@nixpkgs.nixlore.dev>
References: <142699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142699/commits/445510ed6997194dac161434b1a22e9eec65c2c4
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-dependency-rev-non-workspace-nested-crate/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/test/import-cargo-lock/git-dependency-rev-non-workspace-nested-crate/default.nix b/pkgs/build-support/rust/test/import-cargo-lock/git-dependency-rev-non-workspace-nested-crate/default.nix
index 6893b8e1f8fd..dcf1e601c31c 100644
--- a/pkgs/build-support/rust/test/import-cargo-lock/git-dependency-rev-non-workspace-nested-crate/default.nix
+++ b/pkgs/build-support/rust/test/import-cargo-lock/git-dependency-rev-non-workspace-nested-crate/default.nix
@@ -1,4 +1,4 @@
-{ rustPlatform, pkg-config, openssl }:
+{ rustPlatform, pkg-config, openssl, lib, darwin, stdenv }:
 
 rustPlatform.buildRustPackage {
   pname = "git-dependency-rev-non-workspace-nested-crate";
@@ -12,6 +12,8 @@ rustPlatform.buildRustPackage {
 
   buildInputs = [
     openssl
+  ] ++ lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.Security
   ];
 
   cargoLock = {
