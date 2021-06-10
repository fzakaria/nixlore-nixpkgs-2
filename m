From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.camlbz2: init 0.7.0
Date: Thu, 10 Jun 2021 10:57:55 +0000
Message-ID: <126469.patch.4873013634de@nixpkgs.nixlore.dev>
In-Reply-To: <126469@nixpkgs.nixlore.dev>
References: <126469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126469/commits/4873013634de24b40d811143544aeb790152d56a
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/camlbz2/default.nix         | 45 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/camlbz2/default.nix

diff --git a/pkgs/development/ocaml-modules/camlbz2/default.nix b/pkgs/development/ocaml-modules/camlbz2/default.nix
new file mode 100644
index 000000000000..7a9fe8bb3c7f
--- /dev/null
+++ b/pkgs/development/ocaml-modules/camlbz2/default.nix
@@ -0,0 +1,45 @@
+{ lib, stdenv, fetchFromGitLab, ocaml, findlib, bzip2, autoconf, automake }:
+
+stdenv.mkDerivation rec {
+  pname = "camlbz2";
+  version = "0.7.0";
+
+  src = fetchFromGitLab {
+    owner = "irill";
+    repo = "camlbz2";
+    rev = version;
+    sha256 = "sha256-jBFEkLN2fbC3LxTu7C0iuhvNg64duuckBHWZoBxrV/U=";
+  };
+
+  preConfigure = ''
+    aclocal -I .
+    autoconf
+  '';
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+  ];
+
+  buildInputs = [
+    ocaml
+    findlib
+    bzip2
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out
+    make install DESTDIR=$out
+    runHook postInstall
+  '';
+
+  # passthru.tests = { inherit dose3; }; # To-Do: To be enabled when Dose3 PR is accepted.
+
+  meta = with lib; {
+    description = "CamlBZ2, OCaml bindings for the libbz2 (AKA, bzip2) (de)compression library.";
+    downloadPage = "https://gitlab.com/irill/camlbz2";
+    license = licenses.lgpl21;
+    maintainers = with maintainers; [ superherointj ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 92894bf7a3bb..49cf8f3d6420 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -139,6 +139,8 @@ let
 
     cairo2 = callPackage ../development/ocaml-modules/cairo2 { };
 
+    camlbz2 = callPackage ../development/ocaml-modules/camlbz2 { };
+
     caqti = callPackage ../development/ocaml-modules/caqti { };
 
     caqti-async = callPackage ../development/ocaml-modules/caqti/async.nix { };
