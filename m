From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ast-grep: fix build on x86_64-darwin
Date: Fri, 19 May 2023 15:21:37 +0000
Message-ID: <232849.patch.99079728ab0a@nixpkgs.nixlore.dev>
In-Reply-To: <232849@nixpkgs.nixlore.dev>
References: <232849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232849/commits/99079728ab0a3f398d05177c188faad21cfc4237
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/ast-grep/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/tools/misc/ast-grep/default.nix b/pkgs/development/tools/misc/ast-grep/default.nix
index caed883531d1..fc23e9e3d2ea 100644
--- a/pkgs/development/tools/misc/ast-grep/default.nix
+++ b/pkgs/development/tools/misc/ast-grep/default.nix
@@ -1,7 +1,9 @@
 { lib
 , rustPlatform
 , fetchFromGitHub
+, stdenv
 }:
+
 rustPlatform.buildRustPackage rec {
   pname = "ast-grep";
   version = "0.5.2";
@@ -20,6 +22,12 @@ rustPlatform.buildRustPackage rec {
     rm .cargo/config.toml
   '';
 
+  checkFlags = lib.optionals (stdenv.isx86_64 && stdenv.isDarwin) [
+    # fails on emulated x86_64-darwin
+    # mach-o file, but is an incompatible architecture (have 'arm64', need 'x86_64')
+    "--skip=test::test_load_parser"
+  ];
+
   meta = with lib; {
     mainProgram = "sg";
     description = "A fast and polyglot tool for code searching, linting, rewriting at large scale";
