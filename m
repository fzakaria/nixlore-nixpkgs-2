From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ocamlPackages.json-wheel: init at 1.0.6
Date: Wed, 22 Dec 2021 09:31:44 +0000
Message-ID: <151722.patch.5a40f7193910@nixpkgs.nixlore.dev>
In-Reply-To: <151722@nixpkgs.nixlore.dev>
References: <151722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151722/commits/5a40f71939109724e160c8cace3f4b0af5542699
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/json-wheel/default.nix      | 54 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/json-wheel/default.nix

diff --git a/pkgs/development/ocaml-modules/json-wheel/default.nix b/pkgs/development/ocaml-modules/json-wheel/default.nix
new file mode 100644
index 000000000000..e0cae3d13623
--- /dev/null
+++ b/pkgs/development/ocaml-modules/json-wheel/default.nix
@@ -0,0 +1,54 @@
+{ stdenv
+, lib
+, fetchurl
+, ocaml
+, findlib
+, which
+, ocamlnet
+}:
+
+stdenv.mkDerivation rec {
+  pname = "json-wheel";
+  version = "1.0.6";
+
+  src = fetchurl {
+    url = "https://github.com/mjambon/mjambon2016/raw/bd644e0a42cacba56d0260982614d1ef5c8305b3/json-wheel-1.0.6.tar.bz2";
+    sha256 = "BYLDP2iG4Yr8izqcMsdjcqFdO8OXSci8G+iLvYrXH8U=";
+  };
+
+  patches = [
+    # Fix build.
+    (fetchurl {
+      name = "json-wheel-1.0.6-safe-string.patch";
+      url = "https://github.com/ocaml/opam-repository/raw/master/packages/json-wheel/json-wheel.1.0.6%2Bsafe-string/files/json-wheel-1.0.6%2Bsafe-string.patch";
+      sha256 = "dvouBFBauQxNElBrhQxVNpos5G+7FYqLwniXGLQTsqQ=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    ocaml
+    findlib
+    which
+  ];
+
+  buildInputs = [
+    ocamlnet
+  ];
+
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+  ];
+
+  preInstall = ''
+    mkdir -p "$out/lib/ocaml/${ocaml.version}/site-lib" "$out/bin"
+  '';
+
+  strictDeps = true;
+
+  meta = {
+    homepage = "https://opam.ocaml.org/packages/json-wheel/";
+    description = "JSON parser and writer, with optional C-style comments";
+    license = lib.licenses.bsd3;
+    platforms = ocaml.meta.platforms or [];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 29284e4ef809..b526949c8c45 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -581,6 +581,8 @@ let
 
     json-data-encoding-bson = callPackage ../development/ocaml-modules/json-data-encoding/bson.nix { };
 
+    json-wheel = callPackage ../development/ocaml-modules/json-wheel { };
+
     junit = callPackage ../development/ocaml-modules/junit { };
     junit_ounit = callPackage ../development/ocaml-modules/junit/ounit.nix { };
     junit_alcotest = callPackage ../development/ocaml-modules/junit/alcotest.nix { };
