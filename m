From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.mlgmp: remove at 20120224 (broken)
Date: Thu, 13 Oct 2022 16:08:07 +0000
Message-ID: <195827.patch.e4177314df9e@nixpkgs.nixlore.dev>
In-Reply-To: <195827@nixpkgs.nixlore.dev>
References: <195827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195827/commits/e4177314df9ebd06461c7ed76b98606b45cc0638
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/mlgmp/default.nix           | 42 -------------------
 pkgs/top-level/ocaml-packages.nix             |  2 -
 2 files changed, 44 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/mlgmp/default.nix

diff --git a/pkgs/development/ocaml-modules/mlgmp/default.nix b/pkgs/development/ocaml-modules/mlgmp/default.nix
deleted file mode 100644
index a396549d76f4..000000000000
--- a/pkgs/development/ocaml-modules/mlgmp/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{stdenv, lib, fetchurl, ocaml, findlib, gmp, mpfr, ncurses }:
-
-if lib.versionAtLeast ocaml.version "4.03"
-then throw "mlgmp is not available for OCaml ${ocaml.version}" else
-
-let
-  pname = "mlgmp";
-in
-
-stdenv.mkDerivation rec {
-  name = "${pname}-${version}";
-  version = "20120224";
-
-  src = fetchurl {
-    url = "http://www-verimag.imag.fr/~monniaux/download/${pname}_${version}.tar.gz";
-    sha256 = "3ce1a53fa452ff5a9ba618864d3bc46ef32190b57202d1e996ca7df837ad4f24";
-  };
-
-  makeFlags = [
-    "DESTDIR=$(out)/lib/ocaml/${ocaml.version}/site-lib/gmp"
-  ];
-
-  preConfigure = "make clean";
-  nativeBuildInputs = [ocaml findlib ];
-  buildInputs = [ gmp mpfr ncurses];
-
-  strictDeps = true;
-
-  createFindlibDestdir = true;
-
-  propagatedbuildInputs = [gmp mpfr ncurses];
-
-  postInstall  = ''
-     cp ${./META} $out/lib/ocaml/${ocaml.version}/site-lib/gmp/META
-  '';
-
-  meta = {
-    homepage = "http://opam.ocamlpro.com/pkg/mlgmp.20120224.html";
-    description = "OCaml bindings to GNU MP library";
-    license = "Free software ?";
-  };
-}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index cf5b4fcb5987..4b53bf3a0180 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -916,8 +916,6 @@ let
 
     mldoc =  callPackage ../development/ocaml-modules/mldoc { };
 
-    mlgmp =  callPackage ../development/ocaml-modules/mlgmp { };
-
     mlgmpidl =  callPackage ../development/ocaml-modules/mlgmpidl { };
 
     mm = callPackage ../development/ocaml-modules/mm { };
