From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.lsp: fix build of version 1.4.1
Date: Fri, 10 Feb 2023 05:29:52 +0000
Message-ID: <215637.patch.daf0f2b3a19f@nixpkgs.nixlore.dev>
In-Reply-To: <215637@nixpkgs.nixlore.dev>
References: <215637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215637/commits/daf0f2b3a19f712315a8bb23571bea36166e3c39
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ocaml-lsp/lsp.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocaml-lsp/lsp.nix b/pkgs/development/ocaml-modules/ocaml-lsp/lsp.nix
index 3111d4277c41..1c7d72cbc36d 100644
--- a/pkgs/development/ocaml-modules/ocaml-lsp/lsp.nix
+++ b/pkgs/development/ocaml-modules/ocaml-lsp/lsp.nix
@@ -26,7 +26,7 @@ buildDunePackage rec {
   pname = "lsp";
   inherit (jsonrpc) version src;
   duneVersion = if lib.versionAtLeast version "1.10.0" then "3" else "2";
-  minimumOCamlVersion =
+  minimalOCamlVersion =
     if lib.versionAtLeast version "1.7.0" then
       "4.12"
     else
@@ -74,7 +74,6 @@ buildDunePackage rec {
       [ pp re ppx_yojson_conv_lib octavius dune-build-info omd cmdliner ocamlformat-rpc-lib ]
     else
       [
-        cppo
         ppx_yojson_conv_lib
         ocaml-syntax-shims
         octavius
@@ -83,6 +82,8 @@ buildDunePackage rec {
         cmdliner
       ];
 
+  nativeBuildInputs = lib.optional (lib.versionOlder version "1.7.0") cppo;
+
   propagatedBuildInputs = [
     csexp
     jsonrpc
