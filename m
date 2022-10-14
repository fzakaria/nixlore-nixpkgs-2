From: "Et7f3" <elie.brami@epita.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cduce: init at 0.7.0-rc11
Date: Fri, 14 Oct 2022 20:22:48 +0000
Message-ID: <196049.patch.99ef53c86d9d@nixpkgs.nixlore.dev>
In-Reply-To: <196049@nixpkgs.nixlore.dev>
References: <196049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196049/commits/99ef53c86d9d3e3631fdd503ccb8ee4de4106bd3
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/cduce/common.nix            | 13 +++++++
 .../ocaml-modules/cduce/default.nix           | 35 +++++++++++++++++++
 .../development/ocaml-modules/cduce/types.nix | 27 ++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  4 +++
 4 files changed, 79 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/cduce/common.nix
 create mode 100644 pkgs/development/ocaml-modules/cduce/default.nix
 create mode 100644 pkgs/development/ocaml-modules/cduce/types.nix

diff --git a/pkgs/development/ocaml-modules/cduce/common.nix b/pkgs/development/ocaml-modules/cduce/common.nix
new file mode 100644
index 000000000000..cae96319f09d
--- /dev/null
+++ b/pkgs/development/ocaml-modules/cduce/common.nix
@@ -0,0 +1,13 @@
+{ lib }:
+
+{
+  version = "0.7.0-rc11";
+  src = builtins.fetchGit {
+    url = "https://gitlab.math.univ-paris-diderot.fr/cduce/cduce.git";
+    rev = "bcbb652879090fe0a0531491d8048296a343cbcf";
+  };
+  meta = {
+      homepage = "https://www.cduce.org";
+      license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/development/ocaml-modules/cduce/default.nix b/pkgs/development/ocaml-modules/cduce/default.nix
new file mode 100644
index 000000000000..9cf18b86ddbd
--- /dev/null
+++ b/pkgs/development/ocaml-modules/cduce/default.nix
@@ -0,0 +1,35 @@
+{ lib, buildDunePackage, cduce-types, menhir, menhirLib, sedlex }:
+
+let
+  common = import ./common.nix {
+    inherit lib;
+  };
+in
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
index 000000000000..b9c1c7bdac67
--- /dev/null
+++ b/pkgs/development/ocaml-modules/cduce/types.nix
@@ -0,0 +1,27 @@
+{ lib, buildDunePackage, num }:
+
+let
+  common = import ./common.nix {
+    inherit lib;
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
index cf5b4fcb5987..57ebef3ebe2b 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -174,6 +174,10 @@ let
 
     caqti-type-calendar = callPackage ../development/ocaml-modules/caqti/type-calendar.nix { };
 
+    cduce = callPackage ../development/ocaml-modules/cduce { };
+
+    cduce-types = callPackage ../development/ocaml-modules/cduce/types.nix { };
+
     cfstream = callPackage ../development/ocaml-modules/cfstream { };
 
     chacha = callPackage ../development/ocaml-modules/chacha { };
