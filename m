From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/68] ocamlPackages.ctypes_stubs_js: init at 0.1
Date: Mon, 01 Aug 2022 01:26:58 +0000
Message-ID: <184394.patch.8e41d6eada00@nixpkgs.nixlore.dev>
In-Reply-To: <184394@nixpkgs.nixlore.dev>
References: <184394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184394/commits/8e41d6eada00e874d80d69b94aadc3df17551b35
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/ctypes_stubs_js/default.nix | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/ctypes_stubs_js/default.nix

diff --git a/pkgs/development/ocaml-modules/ctypes_stubs_js/default.nix b/pkgs/development/ocaml-modules/ctypes_stubs_js/default.nix
new file mode 100644
index 000000000000..1cffedb4ea36
--- /dev/null
+++ b/pkgs/development/ocaml-modules/ctypes_stubs_js/default.nix
@@ -0,0 +1,32 @@
+{
+  pkgs, stdenv, lib, fetchurl, buildDunePackage
+, integers_stubs_js, ctypes, ppx_expect
+}:
+
+buildDunePackage rec {
+  pname = "ctypes_stubs_js";
+  version = "0.1";
+
+  minimumOCamlVersion = "4.08";
+  useDune2 = true;
+
+  src = fetchurl {
+    url = "https://gitlab.com/nomadic-labs/${pname}/-/archive/${version}/${pname}-${version}.tar.gz";
+    sha256 = "74ab170e064bff88eaa592efc992d24fa1665c67047fc822276eae52c0f3384d";
+  };
+
+  propagatedBuildInputs = [ integers_stubs_js ];
+  checkInputs = [
+    ctypes
+    ppx_expect
+    pkgs.nodejs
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
