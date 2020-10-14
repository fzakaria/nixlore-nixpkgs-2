From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlformat: refactor
Date: Wed, 14 Oct 2020 14:35:55 +0000
Message-ID: <100502.patch.df1ca8e2cf5b@nixpkgs.nixlore.dev>
In-Reply-To: <100502@nixpkgs.nixlore.dev>
References: <100502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100502/commits/df1ca8e2cf5b2ddf8e41c8ad665861475942df03
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/ocaml/ocamlformat/default.nix       | 86 ++-----------------
 .../tools/ocaml/ocamlformat/generic.nix       | 68 +++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 76 insertions(+), 80 deletions(-)
 create mode 100644 pkgs/development/tools/ocaml/ocamlformat/generic.nix

diff --git a/pkgs/development/tools/ocaml/ocamlformat/default.nix b/pkgs/development/tools/ocaml/ocamlformat/default.nix
index 5b607d3d6c64..1de95187af2f 100644
--- a/pkgs/development/tools/ocaml/ocamlformat/default.nix
+++ b/pkgs/development/tools/ocaml/ocamlformat/default.nix
@@ -1,115 +1,43 @@
-{ lib, fetchurl, fetchzip, ocamlPackages }:
+{ lib, fetchurl, fetchzip, callPackage }:
 
-with ocamlPackages;
-
-let
-  mkOCamlformat = {
-      version,
-      sha256,
-      buildInputs,
-      useDune2 ? true,
-      tarballName ? "ocamlformat-${version}.tbz",
-      # The 'src' argument can be removed when 0.11.0 is pruned
-      src ? fetchurl {
-          url = "https://github.com/ocaml-ppx/ocamlformat/releases/download/${version}/${tarballName}";
-          inherit sha256;
-        }
-    }:
-    buildDunePackage rec {
-      pname = "ocamlformat";
-
-      minimumOCamlVersion = "4.06";
-
-      inherit src version useDune2 buildInputs;
-
-      meta = {
-        homepage = "https://github.com/ocaml-ppx/ocamlformat";
-        description = "Auto-formatter for OCaml code";
-        maintainers = [ lib.maintainers.Zimmi48 lib.maintainers.marsam ];
-        license = lib.licenses.mit;
-      };
-    };
-
-  post_0_11_buildInputs = [
-    base
-    cmdliner
-    fpath
-    ocaml-migrate-parsetree
-    odoc
-    re
-    stdio
-    uuseg
-    uutf
-  ];
-
-  post_0_14_buildInputs = [
-    base
-    cmdliner
-    fpath
-    ocaml-migrate-parsetree
-    odoc
-    re
-    stdio
-    uuseg
-    uutf
-    fix
-    menhir
-  ];
-in
+let mkOCamlformat = callPackage ./generic.nix; in
 
 # Older versions should be removed when their usage decrease
 # This script scraps Github looking for OCamlformat's options and versions usage:
 #  https://gist.github.com/Julow/110dc94308d6078225e0665e3eccd433
 
 rec {
-  ocamlformat_0_11_0 = mkOCamlformat rec {
+  ocamlformat_0_11_0 = mkOCamlformat {
     version = "0.11.0";
-    src = fetchzip {
-      url = "https://github.com/ocaml-ppx/ocamlformat/archive/0.11.0.tar.gz";
-      inherit sha256;
-    };
-    sha256 = "0zvjn71jd4d3znnpgh0yphb2w8ggs457b6bl6cg1fmpdgxnds6yx";
-    useDune2 = false;
-    buildInputs = post_0_11_buildInputs;
   };
 
   ocamlformat_0_12 = mkOCamlformat {
     version = "0.12";
-    sha256 = "1zi8x597dhp2822j6j28s84yyiqppl7kykpwqqclx6ybypvlzdpj";
-    useDune2 = false;
-    buildInputs = post_0_11_buildInputs;
   };
 
   ocamlformat_0_13_0 = mkOCamlformat rec {
     version = "0.13.0";
-    sha256 = "0ki2flqi3xkhw9mfridivb6laxm7gml8rj9qz42vqmy9yx76jjxq";
     tarballName = "ocamlformat-${version}-2.tbz";
-    useDune2 = false;
-    buildInputs = post_0_11_buildInputs;
   };
 
   ocamlformat_0_14_0 = mkOCamlformat {
     version = "0.14.0";
-    sha256 = "070c0x6z5y0lyls56zm34g8lyc093wkr0jfp50dvrkr9fk1sx2wi";
-    buildInputs = post_0_14_buildInputs;
   };
 
   ocamlformat_0_14_1 = mkOCamlformat {
     version = "0.14.1";
-    sha256 = "03wn46xib63748157xchj7gflkw5000fcjw6n89h9g82q9slazaa";
-    buildInputs = post_0_14_buildInputs;
   };
 
   ocamlformat_0_14_2 = mkOCamlformat {
     version = "0.14.2";
-    sha256 = "16phz1sg9b070p6fm8d42j0piizg05vghdjmw8aj7xm82b1pm7sz";
-    buildInputs = post_0_14_buildInputs;
+  };
+
+  ocamlformat_0_14_3 = mkOCamlformat {
+    version = "0.14.3";
   };
 
   ocamlformat_0_15_0 = mkOCamlformat {
     version = "0.15.0";
-    sha256 = "0190vz59n6ma9ca1m3syl3mc8i1smj1m3d8x1jp21f710y4llfr6";
-    buildInputs = post_0_14_buildInputs;
   };
 
   ocamlformat = ocamlformat_0_15_0;
diff --git a/pkgs/development/tools/ocaml/ocamlformat/generic.nix b/pkgs/development/tools/ocaml/ocamlformat/generic.nix
new file mode 100644
index 000000000000..c39ade7c0745
--- /dev/null
+++ b/pkgs/development/tools/ocaml/ocamlformat/generic.nix
@@ -0,0 +1,68 @@
+{ lib, fetchurl, fetchzip, ocamlPackages
+, version
+, tarballName ? "ocamlformat-${version}.tbz",
+}:
+
+let src =
+  if version == "0.11.0"
+  then fetchzip {
+    url = "https://github.com/ocaml-ppx/ocamlformat/archive/0.11.0.tar.gz";
+    sha256 = "0zvjn71jd4d3znnpgh0yphb2w8ggs457b6bl6cg1fmpdgxnds6yx";
+  } else fetchurl {
+    url = "https://github.com/ocaml-ppx/ocamlformat/releases/download/${version}/${tarballName}";
+    sha256 = {
+      "0.12" = "1zi8x597dhp2822j6j28s84yyiqppl7kykpwqqclx6ybypvlzdpj";
+      "0.13.0" = "0ki2flqi3xkhw9mfridivb6laxm7gml8rj9qz42vqmy9yx76jjxq";
+      "0.14.0" = "070c0x6z5y0lyls56zm34g8lyc093wkr0jfp50dvrkr9fk1sx2wi";
+      "0.14.1" = "03wn46xib63748157xchj7gflkw5000fcjw6n89h9g82q9slazaa";
+      "0.14.2" = "16phz1sg9b070p6fm8d42j0piizg05vghdjmw8aj7xm82b1pm7sz";
+      "0.14.3" = "13pfakdncddm41cp61p0l98scawbvhx1q4zdsglv7ph87l7zwqfl";
+      "0.15.0" = "0190vz59n6ma9ca1m3syl3mc8i1smj1m3d8x1jp21f710y4llfr6";
+    }."${version}";
+  }
+; in
+
+with ocamlPackages;
+
+buildDunePackage rec {
+  pname = "ocamlformat";
+  inherit src version;
+
+  minimumOCamlVersion = "4.06";
+
+  useDune2 = lib.versionAtLeast version "0.14";
+
+  buildInputs =
+    if lib.versionAtLeast version "0.14"
+    then [
+      base
+      cmdliner
+      fpath
+      ocaml-migrate-parsetree
+      odoc
+      re
+      stdio
+      uuseg
+      uutf
+      fix
+      menhir
+    ] else [
+      base
+      cmdliner
+      fpath
+      ocaml-migrate-parsetree
+      odoc
+      re
+      stdio
+      uuseg
+      uutf
+    ];
+
+  meta = {
+    homepage = "https://github.com/ocaml-ppx/ocamlformat";
+    description = "Auto-formatter for OCaml code";
+    maintainers = [ lib.maintainers.Zimmi48 lib.maintainers.marsam ];
+    license = lib.licenses.mit;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 94112767683a..674793d07cb0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9584,7 +9584,7 @@ in
   inherit (callPackage ../development/tools/ocaml/ocamlformat { })
     ocamlformat # latest version
     ocamlformat_0_11_0 ocamlformat_0_12 ocamlformat_0_13_0 ocamlformat_0_14_0
-    ocamlformat_0_14_1 ocamlformat_0_14_2 ocamlformat_0_15_0;
+    ocamlformat_0_14_1 ocamlformat_0_14_2 ocamlformat_0_14_3 ocamlformat_0_15_0;
 
   orc = callPackage ../development/compilers/orc { };
 
