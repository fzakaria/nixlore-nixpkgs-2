From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-dist: 0.0.3 -> 0.0.4
Date: Fri, 03 Mar 2023 15:54:31 +0000
Message-ID: <219378.patch.fa71352fb08d@nixpkgs.nixlore.dev>
In-Reply-To: <219378@nixpkgs.nixlore.dev>
References: <219378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219378/commits/fa71352fb08d8abb5fece98c20f88e2389eeee86
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/axodotdev/cargo-dist/compare/v0.0.3...v0.0.4

Changelog: https://github.com/axodotdev/cargo-dist/blob/v0.0.4/CHANGELOG.md
---
 pkgs/development/tools/rust/cargo-dist/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-dist/default.nix b/pkgs/development/tools/rust/cargo-dist/default.nix
index 580a31945b75..508580e3cb89 100644
--- a/pkgs/development/tools/rust/cargo-dist/default.nix
+++ b/pkgs/development/tools/rust/cargo-dist/default.nix
@@ -3,20 +3,22 @@
 , fetchFromGitHub
 , pkg-config
 , bzip2
+, stdenv
+, rustup
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "cargo-dist";
-  version = "0.0.3";
+  version = "0.0.4";
 
   src = fetchFromGitHub {
     owner = "axodotdev";
     repo = "cargo-dist";
     rev = "v${version}";
-    hash = "sha256-I++dffdEXDg55WR66+Zl5P2KBvt19sp3aZkXA1GBb4A=";
+    hash = "sha256-7JbWcG5FDJaXvtEQKlOgbsFpFQQ3n02MVFD+lCFXtt0=";
   };
 
-  cargoHash = "sha256-fLHkW28V5MBQeQDd0VrtEjou5FYwArkNDtS/jXKo8G8=";
+  cargoHash = "sha256-TY1YRtre2rz0Hh+6ca22i+XCBMOEOS3QnSsf/rfY47g=";
 
   nativeBuildInputs = [
     pkg-config
@@ -26,6 +28,10 @@ rustPlatform.buildRustPackage rec {
     bzip2
   ];
 
+  nativeCheckInputs = lib.optionals stdenv.isDarwin [
+    rustup
+  ];
+
   meta = with lib; {
     description = "A tool for building final distributable artifacts and uploading them to an archive";
     homepage = "https://github.com/axodotdev/cargo-dist";
