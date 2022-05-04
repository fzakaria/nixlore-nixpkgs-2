From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_ocamlPackages.easy-format:_1.2.0_=E2=86=92_1.3.2?=
Date: Wed, 04 May 2022 15:19:00 +0000
Message-ID: <171544.patch.a798bfbd11c0@nixpkgs.nixlore.dev>
In-Reply-To: <171544@nixpkgs.nixlore.dev>
References: <171544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171544/commits/a798bfbd11c07da8a0d2b03d2d6a4454749b26ab
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/easy-format/default.nix     | 21 ++++++-------------
 1 file changed, 6 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/ocaml-modules/easy-format/default.nix b/pkgs/development/ocaml-modules/easy-format/default.nix
index a6e78977846c..a3fb97229657 100644
--- a/pkgs/development/ocaml-modules/easy-format/default.nix
+++ b/pkgs/development/ocaml-modules/easy-format/default.nix
@@ -1,24 +1,15 @@
-{ lib, stdenv, fetchFromGitHub, ocaml, findlib }:
-
-stdenv.mkDerivation rec {
+{ lib, fetchurl, buildDunePackage }:
 
+buildDunePackage rec {
   pname = "easy-format";
-  version = "1.2.0";
+  version = "1.3.2";
 
-  src = fetchFromGitHub {
-    owner = "mjambon";
-    repo = "easy-format";
-    rev = "v${version}";
-    sha256 = "sha256-qf73+T9a+eDy78iZgpA08TjIo+lvjftfSkwyT3M96gE=";
+  src = fetchurl {
+    url = "https://github.com/ocaml-community/easy-format/releases/download/${version}/easy-format-${version}.tbz";
+    sha256 = "sha256:09hrikx310pac2sb6jzaa7k6fmiznnmhdsqij1gawdymhawc4h1l";
   };
 
-  nativeBuildInputs = [ ocaml findlib ];
-  strictDeps = true;
-
-  createFindlibDestdir = true;
-
   doCheck = true;
-  checkTarget = "test";
 
   meta = with lib; {
     description = "A high-level and functional interface to the Format module of the OCaml standard library";
