From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cduce: init at 0.7.0-rc11
Date: Sun, 29 Jan 2023 09:25:01 +0000
Message-ID: <213328.patch.09bd07f08d89@nixpkgs.nixlore.dev>
In-Reply-To: <213328@nixpkgs.nixlore.dev>
References: <213328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213328/commits/09bd07f08d8954cfc299da9d1445acbe20317672
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/cduce/common.nix            | 14 +++++++
 .../ocaml-modules/cduce/default.nix           | 39 +++++++++++++++++++
 .../development/ocaml-modules/cduce/types.nix | 27 +++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  4 ++
 4 files changed, 84 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/cduce/common.nix
 create mode 100644 pkgs/development/ocaml-modules/cduce/default.nix
 create mode 100644 pkgs/development/ocaml-modules/cduce/types.nix

diff --git a/pkgs/development/ocaml-modules/cduce/common.nix b/pkgs/development/ocaml-modules/cduce/common.nix
new file mode 100644
index 000000000000..b3b4158c0a2c
--- /dev/null
+++ b/pkgs/development/ocaml-modules/cduce/common.nix
@@ -0,0 +1,14 @@
+{ lib, fetchgit }:
+
+{
+  version = "0.7.0-rc11";
+  src = fetchgit {
+    url = "https://gitlab.math.univ-paris-diderot.fr/cduce/cduce.git";
+    rev = "bcbb652879090fe0a0531491d8048296a343cbcf";
+    hash = "sha256-Ad5wVh/CWS+jxzVvDG4p3F8psxAI9Ac0UFB3C4vWgLI=";
+  };
+  meta = {
+    homepage = "https://www.cduce.org";
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/development/ocaml-modules/cduce/default.nix b/pkgs/development/ocaml-modules/cduce/default.nix
new file mode 100644
index 000000000000..3b974506eaa2
--- /dev/null
+++ b/pkgs/development/ocaml-modules/cduce/default.nix
@@ -0,0 +1,39 @@
+{ lib, fetchgit, buildDunePackage, cduce-types, menhir, menhirLib, ocaml, sedlex }:
+
+let
+  common = import ./common.nix {
+    inherit lib fetchgit;
+  };
+in
+
+lib.throwIf (lib.versionAtLeast ocaml.version "4.13")
+  "cduce is not available for OCaml ${ocaml.version}"
+
+buildDunePackage rec {
+  pname = "cduce";
+
+  # opam file say 4.07 but sedlex is 4.08
+  minimalOCamlVersion = "4.08";
+
+  inherit (common) src version;
+
+  nativeBuildInputs = [
+    menhir
+  ];
+
+  propagatedBuildInputs = [
+    cduce-types
+    menhirLib
+    sedlex
+  ];
+
+  meta = with lib; common.meta // {
+    description = ''
+      CDuce is a functional, impure, staticaly typed
+       programming language. It features a OCaml-like syntax with built-in constructs for
+       extensible records, overloaded functions and XML document and document types.
+       Its type system is based on semantic subtyping and features regular expresison
+       types.
+    '';
+  };
+}
diff --git a/pkgs/development/ocaml-modules/cduce/types.nix b/pkgs/development/ocaml-modules/cduce/types.nix
new file mode 100644
index 000000000000..f1188eb516d6
--- /dev/null
+++ b/pkgs/development/ocaml-modules/cduce/types.nix
@@ -0,0 +1,27 @@
+{ lib, fetchgit, buildDunePackage, num }:
+
+let
+  common = import ./common.nix {
+    inherit lib fetchgit;
+  };
+in
+buildDunePackage rec {
+  pname = "cduce-types";
+
+  minimalOCamlVersion = "4.04.2";
+
+  inherit (common) src version;
+
+  propagatedBuildInputs = [
+    num
+  ];
+
+  meta = with lib; common.meta // {
+    description = ''
+      This library implements set-theoretic types with
+       semantic subtyping. It is at the heart of the CDuce compiler, but
+       can also be reused as a stand-alone library to experiment with
+       semantic subtyping.
+    '';
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 03bd642550f1..c66fc9cbb7e6 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -180,6 +180,10 @@ let
 
     caqti-type-calendar = callPackage ../development/ocaml-modules/caqti/type-calendar.nix { };
 
+    cduce = callPackage ../development/ocaml-modules/cduce { };
+
+    cduce-types = callPackage ../development/ocaml-modules/cduce/types.nix { };
+
     cfstream = callPackage ../development/ocaml-modules/cfstream { };
 
     chacha = callPackage ../development/ocaml-modules/chacha { };
