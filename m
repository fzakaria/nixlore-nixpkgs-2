From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.biniou: remove legacy version 1.0.9 for OCaml < 4.02
Date: Wed, 04 May 2022 15:18:59 +0000
Message-ID: <171544.patch.a0d549fad7a1@nixpkgs.nixlore.dev>
In-Reply-To: <171544@nixpkgs.nixlore.dev>
References: <171544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171544/commits/a0d549fad7a1be0c678bfd15ac27471cb5260aa9
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/biniou/1.0.nix | 39 -------------------
 pkgs/top-level/ocaml-packages.nix             |  5 +--
 2 files changed, 1 insertion(+), 43 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/biniou/1.0.nix

diff --git a/pkgs/development/ocaml-modules/biniou/1.0.nix b/pkgs/development/ocaml-modules/biniou/1.0.nix
deleted file mode 100644
index ec81e5b8db91..000000000000
--- a/pkgs/development/ocaml-modules/biniou/1.0.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{lib, stdenv, fetchurl, ocaml, findlib, easy-format}:
-let
-  pname = "biniou";
-  version = "1.0.9";
-  webpage = "http://mjambon.com/${pname}.html";
-in
-
-assert lib.versionAtLeast (lib.getVersion ocaml) "3.11";
-
-stdenv.mkDerivation rec {
-
-  name = "${pname}-${version}";
-
-  src = fetchurl {
-    url = "http://mjambon.com/releases/${pname}/${name}.tar.gz";
-    sha256 = "14j3hrhbjqxbizr1pr8fcig9dmfzhbjjwzwyc99fcsdic67w8izb";
-  };
-
-  nativeBuildInputs = [ ocaml findlib ];
-  buildInputs = [ easy-format ];
-
-  strictDeps = true;
-
-  createFindlibDestdir = true;
-
-  makeFlags = [ "PREFIX=$(out)" ];
-
-  preBuild = ''
-    mkdir -p $out/bin
-  '';
-
-  meta = with lib; {
-    description = "A binary data format designed for speed, safety, ease of use and backward compatibility as protocols evolve";
-    homepage = webpage;
-    license = licenses.bsd3;
-    maintainers = [ maintainers.vbgl ];
-    platforms = ocaml.meta.platforms or [];
-  };
-}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 9d7bce728c55..4bb51cf75bda 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -139,10 +139,7 @@ let
 
     benchmark = callPackage ../development/ocaml-modules/benchmark { };
 
-    biniou =
-      if lib.versionOlder "4.02" ocaml.version
-      then callPackage ../development/ocaml-modules/biniou { }
-      else callPackage ../development/ocaml-modules/biniou/1.0.nix { };
+    biniou = callPackage ../development/ocaml-modules/biniou { };
 
     bisect_ppx = callPackage ../development/ocaml-modules/bisect_ppx { };
 
