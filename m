From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ocamlPackages.qcheck-multicoretests-util: init at 0.2
Date: Mon, 21 Aug 2023 06:12:53 +0000
Message-ID: <250493.patch.aa47da4c2c37@nixpkgs.nixlore.dev>
In-Reply-To: <250493@nixpkgs.nixlore.dev>
References: <250493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250493/commits/aa47da4c2c37d2889c85885c401c805bf4fb9844
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../qcheck/multicoretests-util.nix            | 28 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/qcheck/multicoretests-util.nix

diff --git a/pkgs/development/ocaml-modules/qcheck/multicoretests-util.nix b/pkgs/development/ocaml-modules/qcheck/multicoretests-util.nix
new file mode 100644
index 000000000000..ec3ba0b1dac1
--- /dev/null
+++ b/pkgs/development/ocaml-modules/qcheck/multicoretests-util.nix
@@ -0,0 +1,28 @@
+{ lib, fetchFromGitHub, buildDunePackage
+, qcheck-core
+}:
+
+buildDunePackage rec {
+  pname = "qcheck-multicoretests-util";
+  version = "0.2";
+
+  src = fetchFromGitHub {
+    owner = "ocaml-multicore";
+    repo = "multicoretests";
+    rev = version;
+    hash = "sha256-U1ZqfWMwpAvbPq5yp2U9YTFklT4MypzTSfNvcKJfaYE=";
+  };
+
+  propagatedBuildInputs = [ qcheck-core ];
+
+  doCheck = true;
+
+  minimalOCamlVersion = "4.12";
+
+  meta = {
+    homepage = "https://github.com/ocaml-multicore/multicoretests";
+    description = "Utility functions for property-based testing of multicore programs";
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.vbgl ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 457f306698e9..3aea5e90b02e 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1464,6 +1464,8 @@ let
 
     qcheck-core = callPackage ../development/ocaml-modules/qcheck/core.nix { };
 
+    qcheck-multicoretests-util = callPackage ../development/ocaml-modules/qcheck/multicoretests-util.nix { };
+
     qcheck-ounit = callPackage ../development/ocaml-modules/qcheck/ounit.nix { };
 
     qtest = callPackage ../development/ocaml-modules/qtest { };
