From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocaml-lsp: init at 2020-07-07
Date: Wed, 08 Jul 2020 02:55:49 +0000
Message-ID: <92675.patch.21dd804f922e@nixpkgs.nixlore.dev>
In-Reply-To: <92675@nixpkgs.nixlore.dev>
References: <92675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92675/commits/21dd804f922e383b41537040d89670372c1991cb
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/ocaml/ocaml-lsp/default.nix         | 33 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/tools/ocaml/ocaml-lsp/default.nix

diff --git a/pkgs/development/tools/ocaml/ocaml-lsp/default.nix b/pkgs/development/tools/ocaml/ocaml-lsp/default.nix
new file mode 100644
index 000000000000..fa49e25af633
--- /dev/null
+++ b/pkgs/development/tools/ocaml/ocaml-lsp/default.nix
@@ -0,0 +1,33 @@
+{ lib, fetchFromGitHub, ocamlPackages }:
+
+with ocamlPackages; buildDunePackage rec {
+  pname = "lsp-unstable";
+  version = "2020-07-08";
+
+  useDune2 = true;
+
+  src = fetchFromGitHub {
+    owner = "ocaml";
+    repo = "ocaml-lsp";
+    rev = "61686edf88b8f893862f9aa152be64e17c92295f";
+    sha256 = "0qgrsrydf6wimy9hrw7b54zwwrg92fr60r6yf3z4ilbrj4nl5xq4";
+    fetchSubmodules = true;
+  };
+
+  buildInputs = [ cppo yojson ppx_yojson_conv_lib stdlib-shims menhir dune-build-info ];
+
+  buildPhase = ''
+    dune build @install
+  '';
+
+  installPhase = ''
+    dune install --prefix=$out --sections bin
+  '';
+
+  meta = with lib; {
+    description = "OCaml Language Server Protocol implementation";
+    homepage = "https://github.com/ocaml/ocaml-lsp";
+    license = licenses.isc;
+    maintainers = [ maintainers.marsam ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b36cffaeb53a..8e85a38cf46c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9210,6 +9210,8 @@ in
 
   ocaml-crunch = ocamlPackages.crunch.bin;
 
+  ocaml-lsp = callPackage ../development/tools/ocaml/ocaml-lsp { };
+
   ocamlformat = callPackage ../development/tools/ocaml/ocamlformat { };
 
   orc = callPackage ../development/compilers/orc { };
