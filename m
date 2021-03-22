From: "Sebastian Wild" <sebastian@wild-siena.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] procs: add libiconv to fix build
Date: Mon, 22 Mar 2021 20:34:40 +0000
Message-ID: <117274.patch.15347ac96526@nixpkgs.nixlore.dev>
In-Reply-To: <117274@nixpkgs.nixlore.dev>
References: <117274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117274/commits/15347ac96526dbb8fab5917573b63692884a43fa
X-GitHub-Login: wildsebastian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails with the error message "ld: library not found for -liconv".
---
 pkgs/tools/admin/procs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/admin/procs/default.nix b/pkgs/tools/admin/procs/default.nix
index 022496cbd58a..b3579c9a4dea 100644
--- a/pkgs/tools/admin/procs/default.nix
+++ b/pkgs/tools/admin/procs/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, rustPlatform, installShellFiles, Security }:
+{ lib, stdenv, fetchFromGitHub, rustPlatform, installShellFiles, libiconv, Security }:
 
 rustPlatform.buildRustPackage rec {
   pname = "procs";
@@ -22,7 +22,7 @@ rustPlatform.buildRustPackage rec {
     done
   '';
 
-  buildInputs = lib.optional stdenv.isDarwin Security;
+  buildInputs = lib.optionals stdenv.isDarwin [ libiconv Security ];
 
   meta = with lib; {
     description = "A modern replacement for ps written in Rust";
