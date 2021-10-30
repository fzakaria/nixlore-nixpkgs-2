From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] ocamlPackages.optcomp: switch to fetchFromGitHub
Date: Sat, 30 Oct 2021 17:15:56 +0000
Message-ID: <143870.patch.3f07af266bd9@nixpkgs.nixlore.dev>
In-Reply-To: <143870@nixpkgs.nixlore.dev>
References: <143870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143870/commits/3f07af266bd92c703f92d797efeddde305c20139
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/optcomp/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/optcomp/default.nix b/pkgs/development/ocaml-modules/optcomp/default.nix
index 55ee0b419c7b..726204f5dd42 100644
--- a/pkgs/development/ocaml-modules/optcomp/default.nix
+++ b/pkgs/development/ocaml-modules/optcomp/default.nix
@@ -1,12 +1,14 @@
-{ stdenv, lib, fetchurl, fetchpatch, ocaml, findlib, ocamlbuild, camlp4 }:
+{ stdenv, lib, fetchFromGitHub, fetchpatch, ocaml, findlib, ocamlbuild, camlp4 }:
 
 stdenv.mkDerivation rec {
   pname = "ocaml-optcomp";
   version = "1.6";
 
-  src = fetchurl {
-    url = "https://github.com/diml/optcomp/archive/${version}.tar.gz";
-    sha256 = "0hhhb2gisah1h22zlg5iszbgqxdd7x85cwd57bd4mfkx9l7dh8jh";
+  src = fetchFromGitHub {
+    owner = "diml";
+    repo = "optcomp";
+    rev = version;
+    sha256 = "sha256-UCLYDk19ukraOqVxVlA/rXX81texPPqFgAEqHZ9YEEI=";
   };
 
   patches =
