From: =?utf-8?q?St=C3=A9phan_Kochen?= <git@stephank.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cargo-insta: fix darwin build
Date: Sun, 09 May 2021 10:06:36 +0000
Message-ID: <122321.patch.b872b54ab08b@nixpkgs.nixlore.dev>
In-Reply-To: <122321@nixpkgs.nixlore.dev>
References: <122321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122321/commits/b872b54ab08b975693cace7d14466775c17aa79c
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cargo-insta/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/rust/cargo-insta/default.nix b/pkgs/development/tools/rust/cargo-insta/default.nix
index 6b5891d89e0d..0c3773933545 100644
--- a/pkgs/development/tools/rust/cargo-insta/default.nix
+++ b/pkgs/development/tools/rust/cargo-insta/default.nix
@@ -1,4 +1,4 @@
-{ lib, rustPlatform, fetchFromGitHub }:
+{ lib, rustPlatform, fetchFromGitHub, libiconv, stdenv }:
 
 rustPlatform.buildRustPackage rec {
   pname = "cargo-insta";
@@ -13,6 +13,7 @@ rustPlatform.buildRustPackage rec {
 
   sourceRoot = "source/cargo-insta";
   cargoSha256 = "01fj2j7ibrk5dyrfkmc610lh1p6f6bgzbgivq3dsd64vslhqmabw";
+  buildInputs = lib.optionals stdenv.isDarwin [ libiconv ];
 
   meta = with lib; {
     description = "A Cargo subcommand for snapshot testing";
