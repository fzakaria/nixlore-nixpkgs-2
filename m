From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clippy: enable debug info
Date: Thu, 13 Apr 2023 14:11:52 +0000
Message-ID: <226021.patch.4df07b822d88@nixpkgs.nixlore.dev>
In-Reply-To: <226021@nixpkgs.nixlore.dev>
References: <226021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226021/commits/4df07b822d8858318a33620dfcc02c8c849a65ac
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was useful while tracking down why clippy was broken when
cross-compiling.
---
 pkgs/development/compilers/rust/clippy.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/rust/clippy.nix b/pkgs/development/compilers/rust/clippy.nix
index 26c73dba33d6..018aba1f3568 100644
--- a/pkgs/development/compilers/rust/clippy.nix
+++ b/pkgs/development/compilers/rust/clippy.nix
@@ -4,6 +4,8 @@ rustPlatform.buildRustPackage {
   pname = "clippy";
   inherit (rustPlatform.rust.rustc) version src;
 
+  separateDebugInfo = true;
+
   # the rust source tarball already has all the dependencies vendored, no need to fetch them again
   cargoVendorDir = "vendor";
   buildAndTestSubdir = "src/tools/clippy";
