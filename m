From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.visitors: 20190711 -> 20200210
Date: Mon, 14 Dec 2020 17:15:32 +0000
Message-ID: <106912.patch.9a7a59aaca93@nixpkgs.nixlore.dev>
In-Reply-To: <106912@nixpkgs.nixlore.dev>
References: <106912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106912/commits/9a7a59aaca93d4ba99424eb752262c73136db71b
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/visitors/default.nix        | 28 +++++++++++--------
 1 file changed, 17 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/ocaml-modules/visitors/default.nix b/pkgs/development/ocaml-modules/visitors/default.nix
index 35cdfc3a9af4..c8d9436461aa 100644
--- a/pkgs/development/ocaml-modules/visitors/default.nix
+++ b/pkgs/development/ocaml-modules/visitors/default.nix
@@ -1,23 +1,29 @@
-{ stdenv, fetchurl, ocaml, findlib, ocamlbuild, cppo, ppx_tools, ppx_deriving, result }:
+{ lib, buildDunePackage, fetchFromGitLab, ppx_tools, ppx_deriving, result, cppo }:
 
-stdenv.mkDerivation {
-  name = "ocaml${ocaml.version}-visitors-20190711";
+buildDunePackage rec {
+  pname = "visitors";
+  version = "20200210";
 
-  src = fetchurl {
-    url = "http://gallium.inria.fr/~fpottier/visitors/visitors-20190711.tar.gz";
-    sha256 = "1h794xczfczf573mpwzm4ah9ir1rbbrkqipbh3aflfpdq2mgsbvg";
+  useDune2 = true;
+
+  minimumOCamlVersion = "4.02.3";
+
+  src = fetchFromGitLab {
+    owner = "fpottier";
+    repo = pname;
+    rev = version;
+    domain = "gitlab.inria.fr";
+    sha256 = "12i099h1hc1walabiwqbinnpgcxkc1wn72913v7v6vvyif21rb5a";
   };
 
-  buildInputs = [ ocaml findlib ocamlbuild cppo ];
-  propagatedBuildInputs = [ ppx_tools ppx_deriving result ];
+  buildInputs = [ cppo ];
 
-  createFindlibDestdir = true;
+  propagatedBuildInputs = [ ppx_tools ppx_deriving result ];
 
-  meta = with stdenv.lib; {
+  meta = with lib; {
     homepage = "https://gitlab.inria.fr/fpottier/visitors";
     license = licenses.lgpl21;
     description = "An OCaml syntax extension (technically, a ppx_deriving plugin) which generates object-oriented visitors for traversing and transforming data structures";
-    inherit (ocaml.meta) platforms;
     maintainers = [ maintainers.marsam ];
   };
 }
