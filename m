From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ocamlPackages.ctypes_stubs_js: init at 0.1
Date: Sat, 03 Sep 2022 07:23:07 +0000
Message-ID: <189556.patch.a75d1d39fbd6@nixpkgs.nixlore.dev>
In-Reply-To: <189556@nixpkgs.nixlore.dev>
References: <189556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189556/commits/a75d1d39fbd6bf5671904cc6b387efebb3d069c5
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/ctypes_stubs_js/default.nix | 36 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  4 +++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/ctypes_stubs_js/default.nix

diff --git a/pkgs/development/ocaml-modules/ctypes_stubs_js/default.nix b/pkgs/development/ocaml-modules/ctypes_stubs_js/default.nix
new file mode 100644
index 000000000000..f7e50ddca700
--- /dev/null
+++ b/pkgs/development/ocaml-modules/ctypes_stubs_js/default.nix
@@ -0,0 +1,36 @@
+{
+  lib, fetchFromGitLab, buildDunePackage
+, integers_stubs_js, ctypes, ppx_expect
+, js_of_ocaml-compiler
+, nodejs
+}:
+
+buildDunePackage rec {
+  pname = "ctypes_stubs_js";
+  version = "0.1";
+
+  minimalOCamlVersion = "4.08";
+
+  src = fetchFromGitLab {
+    owner = "nomadic-labs";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-OJIzg2hnwkXkQHd4bRR051eLf4HNWa/XExxbj46SyUs=";
+  };
+
+  propagatedBuildInputs = [ integers_stubs_js ];
+  checkInputs = [
+    ctypes
+    js_of_ocaml-compiler
+    ppx_expect
+    nodejs
+  ];
+  doCheck = true;
+
+  meta = {
+    description = "Js_of_ocaml Javascript stubs for the OCaml ctypes library";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bezmuth ];
+    homepage = "https://gitlab.com/nomadic-labs/ctypes_stubs_js";
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 30437fb92cfb..547050b4f39b 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -274,6 +274,10 @@ let
 
     ctypes = callPackage ../development/ocaml-modules/ctypes { };
 
+    ctypes_stubs_js = callPackage ../development/ocaml-modules/ctypes_stubs_js {
+      inherit (pkgs) nodejs;
+    };
+
     dap =  callPackage ../development/ocaml-modules/dap { };
 
     data-encoding = callPackage ../development/ocaml-modules/data-encoding { };
