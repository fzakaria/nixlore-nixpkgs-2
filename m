From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.hacl-star: init at 0.3.2
Date: Thu, 15 Jul 2021 14:00:50 +0000
Message-ID: <130277.patch.4efb520719ea@nixpkgs.nixlore.dev>
In-Reply-To: <130277@nixpkgs.nixlore.dev>
References: <130277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130277/commits/4efb520719ea816a1c6b562f51eb7d51fe6a81e9
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use fetchzip
---
 .../ocaml-modules/hacl-star/default.nix       | 18 +++++++
 .../ocaml-modules/hacl-star/raw.nix           | 47 +++++++------------
 pkgs/top-level/ocaml-packages.nix             |  1 +
 3 files changed, 36 insertions(+), 30 deletions(-)
 create mode 100644 pkgs/development/ocaml-modules/hacl-star/default.nix

diff --git a/pkgs/development/ocaml-modules/hacl-star/default.nix b/pkgs/development/ocaml-modules/hacl-star/default.nix
new file mode 100644
index 000000000000..8a29439c7a59
--- /dev/null
+++ b/pkgs/development/ocaml-modules/hacl-star/default.nix
@@ -0,0 +1,18 @@
+{ lib, buildDunePackage, hacl-star-raw, zarith, cppo }:
+
+buildDunePackage {
+  pname = "hacl-star";
+
+  inherit (hacl-star-raw) version src meta doCheck minimalOCamlVersion;
+
+  useDune2 = true;
+
+  propagatedBuildInputs = [
+    hacl-star-raw
+    zarith
+  ];
+
+  buildInputs = [
+    cppo
+  ];
+}
diff --git a/pkgs/development/ocaml-modules/hacl-star/raw.nix b/pkgs/development/ocaml-modules/hacl-star/raw.nix
index 14fead8d1c28..cd1217b97101 100644
--- a/pkgs/development/ocaml-modules/hacl-star/raw.nix
+++ b/pkgs/development/ocaml-modules/hacl-star/raw.nix
@@ -1,38 +1,30 @@
-{ lib, which, stdenv, fetchFromGitHub, ocaml, findlib, hacl-star, ctypes, cppo }:
+{ lib, which, stdenv, fetchzip, ocaml, findlib, hacl-star, ctypes, cppo }:
 
 stdenv.mkDerivation rec {
-  pname = "hacl-star-raw";
+  pname = "ocaml${ocaml.version}-hacl-star-raw";
   version = "0.3.2";
 
-  /*
-    I can't get this to work since they publish a built, tarball
-    src = fetchFromGitHub {
-    owner = "project-everest";
-    repo = "hacl-star";
-    rev = "ocaml-v${version}";
-    sha256 = "1pg7fyvjx6gyf4819kxspc1f0w530c5mqmlp1jy2h80bl8aaa83s";
-    };
-  */
-
-  src = builtins.fetchurl {
+  src = fetchzip {
     url = "https://github.com/project-everest/hacl-star/releases/download/ocaml-v${version}/hacl-star.${version}.tar.gz";
-    sha256 = "0iybh7nnxyf4r97px2154a2p534cxvlwxgrzi5lq7hh5mpvx6ykb";
+    sha256 = "1wp27vf0g43ggs7cv85hpa62jjvzkwzzg5rfznbwac6j6yr17zc7";
+    stripRoot = false;
   };
-  sourceRoot = ".";
+
+  sourceRoot = "./source/raw";
+
+  minimalOCamlVersion = "4.05";
 
   postPatch = ''
-    patchShebangs ./raw
+    patchShebangs ./
   '';
 
-  configurePhase = ''
-    cd raw
-    ./configure
-    cd ..
+  preInstall = ''
+    mkdir -p $OCAMLFIND_DESTDIR/stublibs
   '';
 
-  buildPhase = ''
-    make -C raw
-  '';
+  installTargets = "install-hacl-star-raw";
+
+  dontAddPrefix = true;
 
   buildInputs = [
     which
@@ -50,15 +42,10 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
-  installPhase = ''
-    make -C raw install-hacl-star-raw
-  '';
-
-  createFindlibDestdir = true;
-
   meta = {
     description = "Auto-generated low-level OCaml bindings for EverCrypt/HACL*";
     license = lib.licenses.asl20;
-    maintainers = lib.maintaners.ulrikstrid;
+    maintainers = [ lib.maintainers.ulrikstrid ];
+    platforms = ocaml.meta.platforms;
   };
 }
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index eeb7f29b9795..2a12df04c0d6 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -417,6 +417,7 @@ let
 
     hacl_x25519 = callPackage ../development/ocaml-modules/hacl_x25519 { };
 
+    hacl-star = callPackage ../development/ocaml-modules/hacl-star { };
     hacl-star-raw = callPackage ../development/ocaml-modules/hacl-star/raw.nix { };
 
     herelib = callPackage ../development/ocaml-modules/herelib { };
