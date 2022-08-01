From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/68] ocamlPackages.integers_stubs_js: init at 1.0
Date: Mon, 01 Aug 2022 01:26:59 +0000
Message-ID: <184394.patch.efca3fc5e2b4@nixpkgs.nixlore.dev>
In-Reply-To: <184394@nixpkgs.nixlore.dev>
References: <184394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184394/commits/efca3fc5e2b463f3f4f3e0d1f11b6ac586c95f16
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../integers_stubs_js/default.nix             | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/integers_stubs_js/default.nix

diff --git a/pkgs/development/ocaml-modules/integers_stubs_js/default.nix b/pkgs/development/ocaml-modules/integers_stubs_js/default.nix
new file mode 100644
index 000000000000..90db85d2af00
--- /dev/null
+++ b/pkgs/development/ocaml-modules/integers_stubs_js/default.nix
@@ -0,0 +1,27 @@
+{
+  stdenv, lib, fetchurl, buildDunePackage
+, js_of_ocaml, zarith_stubs_js
+}:
+
+buildDunePackage rec {
+  pname = "integers_stubs_js";
+  version = "1.0";
+
+  minimumOCamlVersion = "4.08";
+  useDune2 = true;
+
+  src = fetchurl {
+    url = "https://github.com/o1-labs/${pname}/archive/${version}.tar.gz";
+    sha256 = "01yzqppwnpzg8cyc0ixw2lc3y87l1hbwbk0siscphmx5r1w8n0yn";
+  };
+
+  propagatedBuildInputs = [ js_of_ocaml zarith_stubs_js ];
+  doCheck = true;
+
+  meta = {
+    description = "Javascript stubs for the integers library in js_of_ocaml";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bezmuth ];
+    homepage = "https://gitlab.com/nomadic-labs/ctypes_stubs_js";
+  };
+}
