From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ocamlPackages.ppxlib-0-20: init at 0.20.0
Date: Tue, 08 Dec 2020 13:32:54 +0000
Message-ID: <106350.patch.13d57261b3d7@nixpkgs.nixlore.dev>
In-Reply-To: <106350@nixpkgs.nixlore.dev>
References: <106350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106350/commits/13d57261b3d7125961299e19610a2748ef4dbdc6
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/ppxlib/0.20.x.nix           | 36 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  8 ++++-
 2 files changed, 43 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/ocaml-modules/ppxlib/0.20.x.nix

diff --git a/pkgs/development/ocaml-modules/ppxlib/0.20.x.nix b/pkgs/development/ocaml-modules/ppxlib/0.20.x.nix
new file mode 100644
index 000000000000..1b9c449c1af1
--- /dev/null
+++ b/pkgs/development/ocaml-modules/ppxlib/0.20.x.nix
@@ -0,0 +1,36 @@
+{ lib, fetchFromGitHub, buildDunePackage, ocaml
+, ocaml-compiler-libs, ocaml-migrate-parsetree, ppx_derivers, sexplib0, stdlib-shims
+, stdio, base, cinaps
+}:
+
+buildDunePackage rec {
+  pname = "ppxlib";
+  version = "0.20.0";
+
+  minimumOCamlVersion = "4.04.1";
+
+  useDune2 = true;
+
+  src = fetchFromGitHub {
+    owner = "ocaml-ppx";
+    repo = pname;
+    rev = version;
+    sha256 = "0nwwvh58hf18wpfh6i5mgsykiaw0rj9vy5id4xmja36s3pm5bcn3";
+  };
+
+  propagatedBuildInputs = [
+    ocaml-compiler-libs ocaml-migrate-parsetree ppx_derivers sexplib0 stdlib-shims
+  ];
+
+  doCheck = lib.versionAtLeast ocaml.version "4.10";
+  checkInputs = [
+    stdio base cinaps
+  ];
+
+  meta = {
+    description = "Comprehensive ppx tool set";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.vbgl ];
+    inherit (src.meta) homepage;
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index b41562594b47..1d60c3b6f687 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -806,7 +806,13 @@ let
 
     ppxfind = callPackage ../development/ocaml-modules/ppxfind { };
 
-    ppxlib = callPackage ../development/ocaml-modules/ppxlib { };
+    ppxlib = ppxlib-0-12;
+
+    ppxlib-0-12 = callPackage ../development/ocaml-modules/ppxlib { };
+
+    ppxlib-0-20 = callPackage ../development/ocaml-modules/ppxlib/0.20.x.nix {
+      ocaml-migrate-parsetree = ocaml-migrate-parsetree-2-1;
+    };
 
     psmt2-frontend = callPackage ../development/ocaml-modules/psmt2-frontend { };
 
