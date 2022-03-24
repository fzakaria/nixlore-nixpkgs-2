From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/46] ocamlPackages.integer_stubs_js: init at 1.0
Date: Thu, 24 Mar 2022 17:36:55 +0000
Message-ID: <165661.patch.a7e7ee60484e@nixpkgs.nixlore.dev>
In-Reply-To: <165661@nixpkgs.nixlore.dev>
References: <165661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165661/commits/a7e7ee60484e1d84eac91b0f57d08f69f482de17
X-GitHub-Login: StridBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../integers_stubs_js/default.nix             | 23 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/integers_stubs_js/default.nix

diff --git a/pkgs/development/ocaml-modules/integers_stubs_js/default.nix b/pkgs/development/ocaml-modules/integers_stubs_js/default.nix
new file mode 100644
index 000000000000..5938288b0ec8
--- /dev/null
+++ b/pkgs/development/ocaml-modules/integers_stubs_js/default.nix
@@ -0,0 +1,23 @@
+{ lib, fetchFromGitHub, buildDunePackage, ocaml, zarith_stubs_js, js_of_ocaml }:
+
+buildDunePackage rec {
+  pname = "integers_stubs_js";
+  version = "1.0";
+  src = fetchFromGitHub {
+    owner = "o1-labs";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-lg5cX9/LQlVmR42XcI17b6KaatnFO2L9A9ZXfID8mTY=";
+  };
+
+  nativeBuildInputs = [ js_of_ocaml ];
+  propagatedBuildInputs = [ zarith_stubs_js ];
+
+  meta = with lib; {
+    homepage = "https://github.com/o1-labs/integers_stubs_js";
+    description = "Javascript stubs for the integers library in js_of_ocaml";
+    license = licenses.mit;
+    maintainers = [ maintainers.ulrikstrid ];
+    inherit (ocaml.meta) platforms;
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 5083f1733cd0..e5fe65fd7544 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -529,6 +529,8 @@ let
 
     integers = callPackage ../development/ocaml-modules/integers { };
 
+    integers_stubs_js = callPackage ../development/ocaml-modules/integers_stubs_js { };
+
     io-page = callPackage ../development/ocaml-modules/io-page { };
 
     io-page-unix = callPackage ../development/ocaml-modules/io-page/unix.nix { };
