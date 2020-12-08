From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ocamlPackages.ppxlib-0-12: split into ppxlib-0-12 and ppxlib-0-8
Date: Tue, 08 Dec 2020 13:32:55 +0000
Message-ID: <106350.patch.ef2e70727337@nixpkgs.nixlore.dev>
In-Reply-To: <106350@nixpkgs.nixlore.dev>
References: <106350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106350/commits/ef2e70727337feb2f34c740e8958c4cf496f1bd3
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/ppxlib/0.12.x.nix           | 26 ++++++++++++
 .../ocaml-modules/ppxlib/0.8.x.nix            | 34 ++++++++++++++++
 .../ocaml-modules/ppxlib/default.nix          | 40 -------------------
 pkgs/top-level/ocaml-packages.nix             | 12 ++++--
 4 files changed, 68 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/development/ocaml-modules/ppxlib/0.12.x.nix
 create mode 100644 pkgs/development/ocaml-modules/ppxlib/0.8.x.nix
 delete mode 100644 pkgs/development/ocaml-modules/ppxlib/default.nix

diff --git a/pkgs/development/ocaml-modules/ppxlib/0.12.x.nix b/pkgs/development/ocaml-modules/ppxlib/0.12.x.nix
new file mode 100644
index 000000000000..16ad76c3c685
--- /dev/null
+++ b/pkgs/development/ocaml-modules/ppxlib/0.12.x.nix
@@ -0,0 +1,26 @@
+{ lib, fetchFromGitHub, buildDunePackage, ocaml
+, ocaml-compiler-libs, ocaml-migrate-parsetree, ppx_derivers, stdio
+}:
+
+buildDunePackage rec {
+  pname = "ppxlib";
+  version = "0.12.0";
+
+  src = fetchFromGitHub {
+    owner = "ocaml-ppx";
+    repo = pname;
+    rev = version;
+    sha256 = "1cg0is23c05k1rc94zcdz452p9zn11dpqxm1pnifwx5iygz3w0a1";
+  };
+
+  propagatedBuildInputs = [
+    ocaml-compiler-libs ocaml-migrate-parsetree ppx_derivers stdio
+  ];
+
+  meta = {
+    description = "Comprehensive ppx tool set";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.vbgl ];
+    inherit (src.meta) homepage;
+  };
+}
diff --git a/pkgs/development/ocaml-modules/ppxlib/0.8.x.nix b/pkgs/development/ocaml-modules/ppxlib/0.8.x.nix
new file mode 100644
index 000000000000..3a516f9815f0
--- /dev/null
+++ b/pkgs/development/ocaml-modules/ppxlib/0.8.x.nix
@@ -0,0 +1,34 @@
+{ lib, fetchFromGitHub, buildDunePackage, ocaml
+, ocaml-compiler-libs, ocaml-migrate-parsetree, ppx_derivers, stdio
+}:
+
+let
+  version = "0.8.1";
+in
+
+if lib.versionAtLeast ocaml.version "4.10"
+then throw "ppxlib-${version} is not available for OCaml ${ocaml.version}"
+else
+
+buildDunePackage rec {
+  pname = "ppxlib";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "ocaml-ppx";
+    repo = pname;
+    rev = version;
+    sha256 = "0vm0jajmg8135scbg0x60ivyy5gzv4abwnl7zls2mrw23ac6kml6";
+  };
+
+  propagatedBuildInputs = [
+    ocaml-compiler-libs ocaml-migrate-parsetree ppx_derivers stdio
+  ];
+
+  meta = {
+    description = "Comprehensive ppx tool set";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.vbgl ];
+    inherit (src.meta) homepage;
+  };
+}
diff --git a/pkgs/development/ocaml-modules/ppxlib/default.nix b/pkgs/development/ocaml-modules/ppxlib/default.nix
deleted file mode 100644
index 8821e5621295..000000000000
--- a/pkgs/development/ocaml-modules/ppxlib/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ lib, fetchFromGitHub, buildDunePackage, ocaml
-, legacy ? false
-, ocaml-compiler-libs, ocaml-migrate-parsetree, ppx_derivers, stdio
-}:
-
-let param =
-  if legacy then {
-    version = "0.8.1";
-    sha256 = "0vm0jajmg8135scbg0x60ivyy5gzv4abwnl7zls2mrw23ac6kml6";
-  } else {
-    version = "0.12.0";
-    sha256 = "1cg0is23c05k1rc94zcdz452p9zn11dpqxm1pnifwx5iygz3w0a1";
-  }; in
-
-if lib.versionAtLeast ocaml.version "4.10" && legacy
-then throw "ppxlib-${param.version} is not available for OCaml ${ocaml.version}"
-else
-
-buildDunePackage rec {
-  pname = "ppxlib";
-  inherit (param) version;
-
-  src = fetchFromGitHub {
-    owner = "ocaml-ppx";
-    repo = pname;
-    rev = version;
-    inherit (param) sha256;
-  };
-
-  propagatedBuildInputs = [
-    ocaml-compiler-libs ocaml-migrate-parsetree ppx_derivers stdio
-  ];
-
-  meta = {
-    description = "Comprehensive ppx tool set";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.vbgl ];
-    inherit (src.meta) homepage;
-  };
-}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 1d60c3b6f687..4c57c21d5c17 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -808,7 +808,9 @@ let
 
     ppxlib = ppxlib-0-12;
 
-    ppxlib-0-12 = callPackage ../development/ocaml-modules/ppxlib { };
+    ppxlib-0-8 = callPackage ../development/ocaml-modules/ppxlib/0.8.x.nix { };
+
+    ppxlib-0-12 = callPackage ../development/ocaml-modules/ppxlib/0.12.x.nix { };
 
     ppxlib-0-20 = callPackage ../development/ocaml-modules/ppxlib/0.20.x.nix {
       ocaml-migrate-parsetree = ocaml-migrate-parsetree-2-1;
@@ -898,7 +900,9 @@ let
 
     ppx_deriving_protobuf = callPackage ../development/ocaml-modules/ppx_deriving_protobuf {};
 
-    ppx_deriving_rpc = callPackage ../development/ocaml-modules/ppx_deriving_rpc { };
+    ppx_deriving_rpc = callPackage ../development/ocaml-modules/ppx_deriving_rpc {
+      ppxlib = ppxlib-0-8;
+    };
 
     ppx_deriving_yojson = callPackage ../development/ocaml-modules/ppx_deriving_yojson {};
 
@@ -1078,14 +1082,14 @@ let
     then import ../development/ocaml-modules/janestreet/0.12.nix {
       inherit ctypes janePackage num octavius re;
       inherit (pkgs) openssl;
-      ppxlib = ppxlib.override { legacy = true; };
+      ppxlib = ppxlib-0-8;
     }
     else import ../development/ocaml-modules/janestreet {
       inherit janePackage ocamlbuild angstrom ctypes cryptokit;
       inherit magic-mime num ocaml-migrate-parsetree octavius ounit;
       inherit ppx_deriving re;
       inherit (pkgs) openssl;
-      ppxlib = ppxlib.override { legacy = true; };
+      ppxlib = ppxlib-0-8;
     };
 
     janeStreet_0_9_0 = import ../development/ocaml-modules/janestreet/old.nix {
