From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/46] ocamlPackages.ctypes_stubs_js: init at 0.1
Date: Thu, 24 Mar 2022 17:36:56 +0000
Message-ID: <165661.patch.579536c56c8c@nixpkgs.nixlore.dev>
In-Reply-To: <165661@nixpkgs.nixlore.dev>
References: <165661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165661/commits/579536c56c8cd31a3c1e48838b32da82403e50bb
X-GitHub-Login: StridBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/ctypes_stubs_js/default.nix | 24 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/ctypes_stubs_js/default.nix

diff --git a/pkgs/development/ocaml-modules/ctypes_stubs_js/default.nix b/pkgs/development/ocaml-modules/ctypes_stubs_js/default.nix
new file mode 100644
index 000000000000..679b71263c52
--- /dev/null
+++ b/pkgs/development/ocaml-modules/ctypes_stubs_js/default.nix
@@ -0,0 +1,24 @@
+{ lib, fetchFromGitLab, buildDunePackage, integers_stubs_js, ctypes, ppx_expect, ocaml }:
+
+buildDunePackage rec {
+  pname = "ctypes_stubs_js";
+  version = "0.1";
+  src = fetchFromGitLab {
+    owner = "nomadic-labs";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-OJIzg2hnwkXkQHd4bRR051eLf4HNWa/XExxbj46SyUs=";
+  };
+
+  propagatedBuildInputs = [ integers_stubs_js ];
+
+  checkInputs = [ ctypes ppx_expect ];
+
+  meta = with lib; {
+    homepage = "https://gitlab.com/nomadic-labs/ctypes_stubs_js";
+    description = "js_of_ocaml stubs for the OCaml integers library";
+    license = licenses.mit;
+    maintainers = [ maintainers.ulrikstrid ];
+    inherit (ocaml.meta) platforms;
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index e5fe65fd7544..009596a08a4e 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -272,6 +272,8 @@ let
 
     ctypes = callPackage ../development/ocaml-modules/ctypes { };
 
+    ctypes_stubs_js = callPackage ../development/ocaml-modules/ctypes_stubs_js { };
+
     dap =  callPackage ../development/ocaml-modules/dap { };
 
     data-encoding = callPackage ../development/ocaml-modules/data-encoding { };
