From: "Frederick Schwalbe" <frederick@fschwal.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] helix: fix UB in diff gutter
Date: Tue, 15 Aug 2023 23:04:29 +0000
Message-ID: <249414.patch.6a9cb4f7a08c@nixpkgs.nixlore.dev>
In-Reply-To: <249414@nixpkgs.nixlore.dev>
References: <249414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249414/commits/6a9cb4f7a08c525ed81e367e261483b4c8bdb736
X-GitHub-Login: atalii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applies https://github.com/helix-editor/helix/pull/7227 as a patch
until the fix is included in the next release.
---
 pkgs/applications/editors/helix/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/helix/default.nix b/pkgs/applications/editors/helix/default.nix
index 1000b700a3e3..b47f7aaceed4 100644
--- a/pkgs/applications/editors/helix/default.nix
+++ b/pkgs/applications/editors/helix/default.nix
@@ -1,4 +1,4 @@
-{ fetchFromGitHub, lib, rustPlatform, installShellFiles, makeWrapper, callPackage }:
+{ fetchFromGitHub, fetchpatch, lib, rustPlatform, installShellFiles, makeWrapper, callPackage }:
 
 let
   version = "23.05";
@@ -13,13 +13,18 @@ let
   grammars = callPackage ./grammars.nix { };
 in rustPlatform.buildRustPackage {
   inherit src version;
-
   pname = "helix";
   # This release tarball includes source code for the tree-sitter grammars,
   # which is not ordinarily part of the repository.
   cargoSha256 = "sha256-/LCtfyDAA2JuioBD/CDMv6OOxM0B9A3PpuVP/YY5oF0=";
 
   nativeBuildInputs = [ installShellFiles makeWrapper ];
+  patches = [
+    (fetchpatch {
+      url = "https://patch-diff.githubusercontent.com/raw/helix-editor/helix/pull/7227.patch";
+      hash = "sha256-dObMKHNJfc5TODUjZ28TVxuTen02rl8HzcXpFWnhB1k=";
+    })
+  ];
 
   postInstall = ''
     # We self build the grammar files
