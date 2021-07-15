From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.hacl-star-raw: init at 0.3.2
Date: Thu, 15 Jul 2021 14:00:49 +0000
Message-ID: <130277.patch.c167db9b758d@nixpkgs.nixlore.dev>
In-Reply-To: <130277@nixpkgs.nixlore.dev>
References: <130277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130277/commits/c167db9b758da21d282db6a7c408132428ab5f01
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/hacl-star/raw.nix           | 64 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/hacl-star/raw.nix

diff --git a/pkgs/development/ocaml-modules/hacl-star/raw.nix b/pkgs/development/ocaml-modules/hacl-star/raw.nix
new file mode 100644
index 000000000000..14fead8d1c28
--- /dev/null
+++ b/pkgs/development/ocaml-modules/hacl-star/raw.nix
@@ -0,0 +1,64 @@
+{ lib, which, stdenv, fetchFromGitHub, ocaml, findlib, hacl-star, ctypes, cppo }:
+
+stdenv.mkDerivation rec {
+  pname = "hacl-star-raw";
+  version = "0.3.2";
+
+  /*
+    I can't get this to work since they publish a built, tarball
+    src = fetchFromGitHub {
+    owner = "project-everest";
+    repo = "hacl-star";
+    rev = "ocaml-v${version}";
+    sha256 = "1pg7fyvjx6gyf4819kxspc1f0w530c5mqmlp1jy2h80bl8aaa83s";
+    };
+  */
+
+  src = builtins.fetchurl {
+    url = "https://github.com/project-everest/hacl-star/releases/download/ocaml-v${version}/hacl-star.${version}.tar.gz";
+    sha256 = "0iybh7nnxyf4r97px2154a2p534cxvlwxgrzi5lq7hh5mpvx6ykb";
+  };
+  sourceRoot = ".";
+
+  postPatch = ''
+    patchShebangs ./raw
+  '';
+
+  configurePhase = ''
+    cd raw
+    ./configure
+    cd ..
+  '';
+
+  buildPhase = ''
+    make -C raw
+  '';
+
+  buildInputs = [
+    which
+    ocaml
+    findlib
+  ];
+
+  propagatedBuildInputs = [
+    ctypes
+  ];
+
+  checkInputs = [
+    cppo
+  ];
+
+  doCheck = true;
+
+  installPhase = ''
+    make -C raw install-hacl-star-raw
+  '';
+
+  createFindlibDestdir = true;
+
+  meta = {
+    description = "Auto-generated low-level OCaml bindings for EverCrypt/HACL*";
+    license = lib.licenses.asl20;
+    maintainers = lib.maintaners.ulrikstrid;
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 53dc64729e1c..eeb7f29b9795 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -417,6 +417,8 @@ let
 
     hacl_x25519 = callPackage ../development/ocaml-modules/hacl_x25519 { };
 
+    hacl-star-raw = callPackage ../development/ocaml-modules/hacl-star/raw.nix { };
+
     herelib = callPackage ../development/ocaml-modules/herelib { };
 
     hidapi = callPackage ../development/ocaml-modules/hidapi { };
