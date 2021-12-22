From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ocamlPackages.grain_dypgen: init at 0.1
Date: Wed, 22 Dec 2021 09:31:45 +0000
Message-ID: <151722.patch.51fc8c47ac04@nixpkgs.nixlore.dev>
In-Reply-To: <151722@nixpkgs.nixlore.dev>
References: <151722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151722/commits/51fc8c47ac048e13fcd206f15ae09fecbab7a478
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/grain_dypgen/default.nix    | 38 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/grain_dypgen/default.nix

diff --git a/pkgs/development/ocaml-modules/grain_dypgen/default.nix b/pkgs/development/ocaml-modules/grain_dypgen/default.nix
new file mode 100644
index 000000000000..012b2f98c4c8
--- /dev/null
+++ b/pkgs/development/ocaml-modules/grain_dypgen/default.nix
@@ -0,0 +1,38 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, ocaml
+, findlib
+}:
+
+stdenv.mkDerivation rec {
+  pname = "grain_dypgen";
+  version = "0.1";
+
+  src = fetchFromGitHub {
+    owner = "grain-lang";
+    repo = "dypgen";
+    rev = version;
+    sha256 = "vTt1hCItFEskiotIbRaHjGz3aAbpaLnPZaXAReOuuPI=";
+  };
+
+  nativeBuildInputs = [
+    ocaml
+    findlib
+  ];
+
+  makeFlags = [
+    "BINDIR=$(out)/bin"
+    "MANDIR=$(out)/usr/share/man/man1"
+    "DYPGENLIBDIR=$(out)/lib/ocaml/${ocaml.version}/site-lib"
+  ];
+
+  strictDeps = true;
+
+  meta = {
+    homepage = "https://github.com/grain-lang/dypgen";
+    description = "Dypgen GLR self extensible parser generator";
+    license = lib.licenses.cecill-b;
+    platforms = ocaml.meta.platforms or [];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index b526949c8c45..f478a3d89c39 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -500,6 +500,8 @@ let
 
     gmetadom = callPackage ../development/ocaml-modules/gmetadom { };
 
+    grain_dypgen = callPackage ../development/ocaml-modules/grain_dypgen { };
+
     graphics =
     if lib.versionOlder "4.09" ocaml.version
     then callPackage ../development/ocaml-modules/graphics { }
