From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ocamlPackages.lablgtk_2_14: remove at 2.14.0 (broken)
Date: Thu, 06 Oct 2022 05:20:06 +0000
Message-ID: <194703.patch.001e9f4391b4@nixpkgs.nixlore.dev>
In-Reply-To: <194703@nixpkgs.nixlore.dev>
References: <194703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194703/commits/001e9f4391b489f0ffbd21631c4a12f37100b424
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/lablgtk/2.14.0.nix          | 41 -------------------
 pkgs/top-level/ocaml-packages.nix             |  3 --
 2 files changed, 44 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/lablgtk/2.14.0.nix

diff --git a/pkgs/development/ocaml-modules/lablgtk/2.14.0.nix b/pkgs/development/ocaml-modules/lablgtk/2.14.0.nix
deleted file mode 100644
index 47f48c89be79..000000000000
--- a/pkgs/development/ocaml-modules/lablgtk/2.14.0.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{ stdenv, lib, fetchurl, ocaml, findlib, pkg-config, gtk2, libgnomecanvas, gtksourceview, camlp4 }:
-
-if lib.versionAtLeast ocaml.version "4.04"
-then throw "lablgtk-2.14 is not available for OCaml ${ocaml.version}" else
-
-let
-  pname = "lablgtk";
-in
-
-stdenv.mkDerivation (rec {
-  name = "${pname}-${version}";
-  version = "2.14.0";
-
-  src = fetchurl {
-    url = "https://forge.ocamlcore.org/frs/download.php/561/${name}.tar.gz";
-    sha256 = "1fnh0amm7lwgyjdhmlqgsp62gwlar1140425yc1j6inwmgnsp0a9";
-  };
-
-  nativeBuildInputs = [ pkg-config ocaml findlib camlp4 ];
-  buildInputs = [ gtk2 libgnomecanvas gtksourceview ];
-
-  configureFlags = [ "--with-libdir=$(out)/lib/ocaml/${ocaml.version}/site-lib" ];
-  buildFlags = [ "world" ];
-
-  preInstall = ''
-    mkdir -p $out/lib/ocaml/${ocaml.version}/site-lib
-    export OCAMLPATH=$out/lib/ocaml/${ocaml.version}/site-lib/:$OCAMLPATH
-  '';
-
-  meta = {
-    branch = "2.14";
-    inherit (ocaml.meta) platforms;
-    maintainers = [
-      lib.maintainers.maggesi
-      lib.maintainers.roconnor
-    ];
-    homepage = "http://wwwfun.kurims.kyoto-u.ac.jp/soft/lsl/lablgtk.html";
-    description = "LablGTK is is an Objective Caml interface to GTK";
-    license = lib.licenses.lgpl21Plus;
-  };
-})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index eb77005a3993..432f33e9ed2a 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -691,9 +691,6 @@ let
 
     lablgtk3-sourceview3 = callPackage ../development/ocaml-modules/lablgtk3/sourceview3.nix { };
 
-    lablgtk_2_14 = callPackage ../development/ocaml-modules/lablgtk/2.14.0.nix {
-      inherit (pkgs.gnome2) libgnomecanvas gtksourceview;
-    };
     lablgtk = callPackage ../development/ocaml-modules/lablgtk {
       inherit (pkgs.gnome2) libgnomecanvas gtksourceview;
     };
