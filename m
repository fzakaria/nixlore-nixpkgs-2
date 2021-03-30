From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pyre: fix evaluation
Date: Tue, 30 Mar 2021 06:26:17 +0000
Message-ID: <118014.patch.6116627d28d3@nixpkgs.nixlore.dev>
In-Reply-To: <118014@nixpkgs.nixlore.dev>
References: <118014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118014/commits/6116627d28d322320a2bb483111bff3799fc1743
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pyre/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/pyre/default.nix b/pkgs/development/tools/pyre/default.nix
index 060875924d80..ba82b292ba1a 100644
--- a/pkgs/development/tools/pyre/default.nix
+++ b/pkgs/development/tools/pyre/default.nix
@@ -1,5 +1,5 @@
-{ stdenv, fetchFromGitHub, ocamlPackages, writeScript
-, dune, python3, rsync, buck, watchman, sqlite }:
+{ lib, stdenv, fetchFromGitHub, ocamlPackages, writeScript
+, dune_1, python3, rsync, buck, watchman, sqlite }:
 let
   # Manually set version - the setup script requires
   # hg and git + keeping the .git directory around.
@@ -39,7 +39,7 @@ let
     ppx_deriving_yojson
     ocamlbuild
     ppxlib
-    dune
+    dune_1
     ounit
     base64
     sqlite.dev
@@ -71,7 +71,7 @@ let
     install -D ./_build/default/main.exe $out/bin/pyre.bin
   '';
 
-  meta = with stdenv.lib; {
+  meta = with lib; {
     description = "A performant type-checker for Python 3";
     homepage = https://pyre-check.org;
     license = licenses.mit;
