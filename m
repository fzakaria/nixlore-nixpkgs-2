From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.tezos: refactor how different protocol packages are created
Date: Thu, 28 Oct 2021 07:47:50 +0000
Message-ID: <143320.patch.b5ff2b6743ce@nixpkgs.nixlore.dev>
In-Reply-To: <143320@nixpkgs.nixlore.dev>
References: <143320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143320/commits/b5ff2b6743cec6782b2a0dcb679c0cb2beb8148a
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ligo: update to 0.36 and use the new tezos packages
---
 pkgs/development/compilers/ligo/default.nix   |  38 +++---
 .../tezos/010-PtGRANAD-test-helpers.nix       |   7 +-
 .../tezos/011-PtHangz2-test-helpers.nix       |   7 +-
 .../tezos/client-010-PtGRANAD.nix             |   7 +-
 .../tezos/client-011-PtHangz2.nix             |   8 +-
 .../tezos/embedded-protocol-010-PtGRANAD.nix  |  23 ----
 .../ocaml-modules/tezos/legacy-store.nix      |   4 +
 .../protocol-010-PtGRANAD-parameters.nix      |  23 ----
 .../tezos/protocol-010-PtGRANAD.nix           |  28 -----
 .../protocol-011-PtHangz2-parameters.nix      |  23 ----
 .../tezos/protocol-011-PtHangz2.nix           |  28 -----
 .../ocaml-modules/tezos/protocol-make.nix     | 118 ++++++++++++++++++
 .../tezos/protocol-plugin-010-PtGRANAD.nix    |  23 ----
 .../ocaml-modules/tezos/rpc-http-server.nix   |  36 ++++++
 .../development/ocaml-modules/tezos/shell.nix |  10 +-
 .../ocaml-modules/tezos/stdlib.nix            |   4 +-
 .../ocaml-modules/tezos/validator.nix         |  37 ++++++
 pkgs/top-level/ocaml-packages.nix             |  31 +++--
 18 files changed, 255 insertions(+), 200 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/tezos/embedded-protocol-010-PtGRANAD.nix
 delete mode 100644 pkgs/development/ocaml-modules/tezos/protocol-010-PtGRANAD-parameters.nix
 delete mode 100644 pkgs/development/ocaml-modules/tezos/protocol-010-PtGRANAD.nix
 delete mode 100644 pkgs/development/ocaml-modules/tezos/protocol-011-PtHangz2-parameters.nix
 delete mode 100644 pkgs/development/ocaml-modules/tezos/protocol-011-PtHangz2.nix
 create mode 100644 pkgs/development/ocaml-modules/tezos/protocol-make.nix
 delete mode 100644 pkgs/development/ocaml-modules/tezos/protocol-plugin-010-PtGRANAD.nix
 create mode 100644 pkgs/development/ocaml-modules/tezos/rpc-http-server.nix
 create mode 100644 pkgs/development/ocaml-modules/tezos/validator.nix

diff --git a/pkgs/development/compilers/ligo/default.nix b/pkgs/development/compilers/ligo/default.nix
index 33a0ad49bd3d..cf1c02614469 100644
--- a/pkgs/development/compilers/ligo/default.nix
+++ b/pkgs/development/compilers/ligo/default.nix
@@ -6,12 +6,12 @@
 
 coq.ocamlPackages.buildDunePackage rec {
   pname = "ligo";
-  version = "0.34.0";
+  version = "0.36.0";
   src = fetchFromGitLab {
     owner = "ligolang";
     repo = "ligo";
     rev = version;
-    sha256 = "sha256-MHkIr+XkW/zrRt+Cg48q4fOWTkNGH0hbf+oU7cAivNE=";
+    sha256 = "sha256-0c2hTtEBbf2EbBMPqAnzHGomRvolHnztbsVB3mDRsGw=";
   };
 
   # The build picks this up for ligo --version
@@ -19,32 +19,32 @@ coq.ocamlPackages.buildDunePackage rec {
 
   useDune2 = true;
 
-  buildInputs = with coq.ocamlPackages; [
+  nativeBuildInputs = with coq.ocamlPackages; [
     coq
+    findlib
     menhir
+    ocaml-recovery-parser
+  ];
+
+  buildInputs = with coq.ocamlPackages; [
+    bisect_ppx
+    cmdliner
+    core
+    data-encoding
+    getopt
+    linenoise
     menhirLib
-    qcheck
     ocamlgraph
+    pprint
     ppx_deriving
     ppx_deriving_yojson
     ppx_expect
-    tezos-base
-    tezos-shell-services
-    tezos-010-PtGRANAD-test-helpers
-    tezos-011-PtHangz2-test-helpers
-    tezos-protocol-010-PtGRANAD-parameters
-    tezos-protocol-010-PtGRANAD
-    tezos-protocol-environment
-    yojson
-    getopt
+    ppx_import
+    qcheck
     terminal_size
-    pprint
-    linenoise
-    data-encoding
-    bisect_ppx
-    cmdliner
-    core
+    tezos-011-PtHangz2-test-helpers
     ocaml-recovery-parser
+    yojson
   ];
 
   checkInputs = [
diff --git a/pkgs/development/ocaml-modules/tezos/010-PtGRANAD-test-helpers.nix b/pkgs/development/ocaml-modules/tezos/010-PtGRANAD-test-helpers.nix
index fe2664333e33..61d2363d13d9 100644
--- a/pkgs/development/ocaml-modules/tezos/010-PtGRANAD-test-helpers.nix
+++ b/pkgs/development/ocaml-modules/tezos/010-PtGRANAD-test-helpers.nix
@@ -5,8 +5,7 @@
 , tezos-base
 , tezos-shell-services
 , tezos-protocol-environment
-, tezos-protocol-010-PtGRANAD
-, tezos-protocol-010-PtGRANAD-parameters
+, tezos-010-PtGRANAD
 , tezos-client-010-PtGRANAD
 , alcotest-lwt
 }:
@@ -21,8 +20,8 @@ buildDunePackage {
     tezos-stdlib-unix
     tezos-shell-services
     tezos-protocol-environment
-    tezos-protocol-010-PtGRANAD
-    tezos-protocol-010-PtGRANAD-parameters
+    tezos-010-PtGRANAD.protocol
+    tezos-010-PtGRANAD.protocol-parameters
     tezos-client-010-PtGRANAD
     alcotest-lwt
   ];
diff --git a/pkgs/development/ocaml-modules/tezos/011-PtHangz2-test-helpers.nix b/pkgs/development/ocaml-modules/tezos/011-PtHangz2-test-helpers.nix
index 589d6465b206..6777189f70ef 100644
--- a/pkgs/development/ocaml-modules/tezos/011-PtHangz2-test-helpers.nix
+++ b/pkgs/development/ocaml-modules/tezos/011-PtHangz2-test-helpers.nix
@@ -3,8 +3,7 @@
 , tezos-stdlib
 , tezos-base
 , tezos-client-011-PtHangz2
-, tezos-protocol-011-PtHangz2
-, tezos-protocol-011-PtHangz2-parameters
+, tezos-011-PtHangz2
 , tezos-protocol-environment
 , tezos-shell-services
 , tezos-stdlib-unix
@@ -19,8 +18,8 @@ buildDunePackage {
   propagatedBuildInputs = [
     tezos-base
     tezos-client-011-PtHangz2
-    tezos-protocol-011-PtHangz2
-    tezos-protocol-011-PtHangz2-parameters
+    tezos-011-PtHangz2.protocol
+    tezos-011-PtHangz2.protocol-parameters
     tezos-protocol-environment
     tezos-shell-services
     tezos-stdlib-unix
diff --git a/pkgs/development/ocaml-modules/tezos/client-010-PtGRANAD.nix b/pkgs/development/ocaml-modules/tezos/client-010-PtGRANAD.nix
index 55a984545088..fe927ee99fe4 100644
--- a/pkgs/development/ocaml-modules/tezos/client-010-PtGRANAD.nix
+++ b/pkgs/development/ocaml-modules/tezos/client-010-PtGRANAD.nix
@@ -4,8 +4,7 @@
 , tezos-mockup-registration
 , tezos-proxy
 , tezos-signer-backends
-, tezos-protocol-010-PtGRANAD-parameters
-, tezos-protocol-plugin-010-PtGRANAD
+, tezos-010-PtGRANAD
 , alcotest-lwt
 , ppx_inline_test
 , cacert
@@ -20,8 +19,8 @@ buildDunePackage {
     tezos-mockup-registration
     tezos-proxy
     tezos-signer-backends
-    tezos-protocol-010-PtGRANAD-parameters
-    tezos-protocol-plugin-010-PtGRANAD
+    tezos-010-PtGRANAD.protocol-parameters
+    tezos-010-PtGRANAD.protocol-plugin
     ppx_inline_test
   ];
 
diff --git a/pkgs/development/ocaml-modules/tezos/client-011-PtHangz2.nix b/pkgs/development/ocaml-modules/tezos/client-011-PtHangz2.nix
index ec564f70f3bd..e16810c1eb3f 100644
--- a/pkgs/development/ocaml-modules/tezos/client-011-PtHangz2.nix
+++ b/pkgs/development/ocaml-modules/tezos/client-011-PtHangz2.nix
@@ -4,8 +4,7 @@
 , tezos-mockup-registration
 , tezos-proxy
 , tezos-signer-backends
-, tezos-protocol-011-PtHangz2-parameters
-, tezos-protocol-plugin-011-PtHangz2
+, tezos-011-PtHangz2
 , alcotest-lwt
 , cacert
 , ppx_inline_test
@@ -23,8 +22,9 @@ buildDunePackage {
     tezos-mockup-registration
     tezos-proxy
     tezos-signer-backends
-    tezos-protocol-011-PtHangz2-parameters
-    tezos-protocol-plugin-011-PtHangz2
+    tezos-011-PtHangz2.protocol
+    tezos-011-PtHangz2.protocol-parameters
+    tezos-011-PtHangz2.protocol-plugin
     ppx_inline_test
   ];
 
diff --git a/pkgs/development/ocaml-modules/tezos/embedded-protocol-010-PtGRANAD.nix b/pkgs/development/ocaml-modules/tezos/embedded-protocol-010-PtGRANAD.nix
deleted file mode 100644
index e2b9a8e8d79b..000000000000
--- a/pkgs/development/ocaml-modules/tezos/embedded-protocol-010-PtGRANAD.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ lib
-, buildDunePackage
-, tezos-stdlib
-, tezos-protocol-010-PtGRANAD
-, tezos-protocol-updater
-}:
-
-buildDunePackage {
-  pname = "tezos-embedded-protocol-010-PtGRANAD";
-  inherit (tezos-stdlib) version useDune2;
-  src = "${tezos-stdlib.base_src}/src";
-
-  propagatedBuildInputs = [
-    tezos-protocol-010-PtGRANAD
-    tezos-protocol-updater
-  ];
-
-  doCheck = true;
-
-  meta = tezos-stdlib.meta // {
-    description = "Tezos/Protocol: economic-protocol definition, embedded in `tezos-node`";
-  };
-}
diff --git a/pkgs/development/ocaml-modules/tezos/legacy-store.nix b/pkgs/development/ocaml-modules/tezos/legacy-store.nix
index b6d9f20df3c7..35155b891741 100644
--- a/pkgs/development/ocaml-modules/tezos/legacy-store.nix
+++ b/pkgs/development/ocaml-modules/tezos/legacy-store.nix
@@ -15,6 +15,10 @@ buildDunePackage {
   inherit (tezos-stdlib) version useDune2;
   src = "${tezos-stdlib.base_src}/src/lib_store/legacy_store";
 
+  postPatch = ''
+    rm -rf vendors
+  '';
+
   propagatedBuildInputs = [
     tezos-context
     tezos-lmdb
diff --git a/pkgs/development/ocaml-modules/tezos/protocol-010-PtGRANAD-parameters.nix b/pkgs/development/ocaml-modules/tezos/protocol-010-PtGRANAD-parameters.nix
deleted file mode 100644
index 832ca9df30ce..000000000000
--- a/pkgs/development/ocaml-modules/tezos/protocol-010-PtGRANAD-parameters.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ lib
-, buildDunePackage
-, tezos-stdlib
-, tezos-protocol-010-PtGRANAD
-, tezos-protocol-environment
-}:
-
-buildDunePackage {
-  pname = "tezos-protocol-010-PtGRANAD-parameters";
-  inherit (tezos-stdlib) version useDune2;
-  src = "${tezos-stdlib.base_src}/src/proto_010_PtGRANAD/lib_parameters";
-
-  propagatedBuildInputs = [
-    tezos-protocol-010-PtGRANAD
-    tezos-protocol-environment
-  ];
-
-  doCheck = true;
-
-  meta = tezos-stdlib.meta // {
-    description = "Tezos/Protocol: parameters";
-  };
-}
diff --git a/pkgs/development/ocaml-modules/tezos/protocol-010-PtGRANAD.nix b/pkgs/development/ocaml-modules/tezos/protocol-010-PtGRANAD.nix
deleted file mode 100644
index 85dc33dc98f1..000000000000
--- a/pkgs/development/ocaml-modules/tezos/protocol-010-PtGRANAD.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib
-, buildDunePackage
-, tezos-stdlib
-, tezos-protocol-compiler
-, tezos-protocol-environment
-}:
-
-buildDunePackage {
-  pname = "tezos-protocol-010-PtGRANAD";
-  inherit (tezos-stdlib) version useDune2;
-  src = "${tezos-stdlib.base_src}/src";
-
-  nativeBuildInputs = [
-    tezos-protocol-compiler
-  ];
-
-  buildInputs = [
-    tezos-protocol-environment
-  ];
-
-  strictDeps = true;
-
-  doCheck = true;
-
-  meta = tezos-stdlib.meta // {
-    description = "Tezos/Protocol: economic-protocol definition";
-  };
-}
diff --git a/pkgs/development/ocaml-modules/tezos/protocol-011-PtHangz2-parameters.nix b/pkgs/development/ocaml-modules/tezos/protocol-011-PtHangz2-parameters.nix
deleted file mode 100644
index 26b05e56f85c..000000000000
--- a/pkgs/development/ocaml-modules/tezos/protocol-011-PtHangz2-parameters.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ lib
-, buildDunePackage
-, tezos-stdlib
-, tezos-protocol-011-PtHangz2
-, tezos-protocol-environment
-}:
-
-buildDunePackage {
-  pname = "tezos-protocol-011-PtHangz2-parameters";
-  inherit (tezos-stdlib) version useDune2;
-  src = "${tezos-stdlib.base_src}/src";
-
-  propagatedBuildInputs = [
-    tezos-protocol-011-PtHangz2
-    tezos-protocol-environment
-  ];
-
-  doCheck = true;
-
-  meta = tezos-stdlib.meta // {
-    description = "Tezos/Protocol: parameters";
-  };
-}
diff --git a/pkgs/development/ocaml-modules/tezos/protocol-011-PtHangz2.nix b/pkgs/development/ocaml-modules/tezos/protocol-011-PtHangz2.nix
deleted file mode 100644
index 3cfb8cced04d..000000000000
--- a/pkgs/development/ocaml-modules/tezos/protocol-011-PtHangz2.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib
-, buildDunePackage
-, tezos-stdlib
-, tezos-protocol-compiler
-, tezos-protocol-environment
-}:
-
-buildDunePackage {
-  pname = "tezos-protocol-011-PtHangz2";
-  inherit (tezos-stdlib) version useDune2;
-  src = "${tezos-stdlib.base_src}/src";
-
-  nativeBuildInputs = [
-    tezos-protocol-compiler
-  ];
-
-  buildInputs = [
-    tezos-protocol-environment
-  ];
-
-  strictDeps = true;
-
-  doCheck = true;
-
-  meta = tezos-stdlib.meta // {
-    description = "Tezos/Protocol: economic-protocol definition";
-  };
-}
diff --git a/pkgs/development/ocaml-modules/tezos/protocol-make.nix b/pkgs/development/ocaml-modules/tezos/protocol-make.nix
new file mode 100644
index 000000000000..565c9359839f
--- /dev/null
+++ b/pkgs/development/ocaml-modules/tezos/protocol-make.nix
@@ -0,0 +1,118 @@
+{ lib
+, buildDunePackage
+, tezos-stdlib
+, tezos-protocol-compiler
+, tezos-protocol-updater
+, tezos-protocol-environment
+, tezos-shell
+, protocol-name
+}:
+
+rec {
+  protocol = buildDunePackage {
+    pname = "tezos-protocol-${protocol-name}";
+    inherit (tezos-stdlib) version useDune2;
+    src = "${tezos-stdlib.base_src}/src";
+
+    strictDeps = true;
+
+    nativeBuildInputs = [
+      tezos-protocol-compiler
+    ];
+
+    doCheck = true;
+
+    meta = tezos-stdlib.meta // {
+      description = "Tezos/Protocol: economic-protocol definition";
+    };
+  };
+
+  protocol-parameters = buildDunePackage {
+    pname = "tezos-protocol-${protocol-name}-parameters";
+    inherit (tezos-stdlib) version useDune2;
+    src = "${tezos-stdlib.base_src}/src";
+
+    strictDeps = true;
+
+    buildInputs = [
+      protocol
+      tezos-protocol-environment
+    ];
+
+    doCheck = true;
+
+    meta = tezos-stdlib.meta // {
+      description = "Tezos/Protocol: parameters";
+    };
+  };
+
+  embedded-protocol = buildDunePackage {
+    pname = "tezos-embedded-protocol-${protocol-name}";
+    inherit (tezos-stdlib) version useDune2;
+    src = "${tezos-stdlib.base_src}/src";
+
+    strictDeps = true;
+
+    nativeBuildInputs = [
+      tezos-protocol-compiler
+    ];
+
+    buildInputs = [
+      tezos-protocol-updater
+    ];
+
+    propagatedBuildInputs = [
+      protocol
+    ];
+
+    doCheck = true;
+
+    meta = tezos-stdlib.meta // {
+      description = "Tezos/Protocol: economic-protocol definition, embedded in `tezos-node`";
+    };
+  };
+
+  protocol-plugin = buildDunePackage {
+    pname = "tezos-protocol-plugin-${protocol-name}";
+    inherit (tezos-stdlib) version useDune2;
+    src = "${tezos-stdlib.base_src}/src";
+
+    strictDeps = true;
+
+    buildInputs = [
+      embedded-protocol
+      protocol
+      tezos-shell
+    ];
+
+    doCheck = true;
+
+    meta = tezos-stdlib.meta // {
+      description = "Tezos/Protocol: protocol plugin registerer";
+    };
+  };
+
+  protocol-plugin-registerer = buildDunePackage {
+    pname = "tezos-protocol-plugin-${protocol-name}-registerer";
+    inherit (tezos-stdlib) version useDune2;
+    src = "${tezos-stdlib.base_src}/src";
+
+    strictDeps = true;
+
+    buildInputs = [
+      protocol
+      embedded-protocol
+      tezos-shell
+    ];
+
+    propagatedBuildInputs = [
+      protocol-plugin
+    ];
+
+    doCheck = true;
+
+    meta = tezos-stdlib.meta // {
+      description = "Tezos/Protocol: protocol plugin registerer";
+    };
+  };
+}
diff --git a/pkgs/development/ocaml-modules/tezos/protocol-plugin-010-PtGRANAD.nix b/pkgs/development/ocaml-modules/tezos/protocol-plugin-010-PtGRANAD.nix
deleted file mode 100644
index 8e80b3c65d31..000000000000
--- a/pkgs/development/ocaml-modules/tezos/protocol-plugin-010-PtGRANAD.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ lib
-, buildDunePackage
-, tezos-stdlib
-, tezos-protocol-010-PtGRANAD
-, tezos-protocol-environment
-}:
-
-buildDunePackage {
-  pname = "tezos-protocol-plugin-010-PtGRANAD";
-  inherit (tezos-stdlib) version useDune2;
-  src = "${tezos-stdlib.base_src}/src/proto_010_PtGRANAD/lib_plugin";
-
-  buildInputs = [
-    tezos-protocol-010-PtGRANAD
-    tezos-protocol-environment
-  ];
-
-  doCheck = true;
-
-  meta = tezos-stdlib.meta // {
-    description = "Tezos/Protocol: protocol plugin registerer";
-  };
-}
diff --git a/pkgs/development/ocaml-modules/tezos/rpc-http-server.nix b/pkgs/development/ocaml-modules/tezos/rpc-http-server.nix
new file mode 100644
index 000000000000..0348d2f23568
--- /dev/null
+++ b/pkgs/development/ocaml-modules/tezos/rpc-http-server.nix
@@ -0,0 +1,36 @@
+{ lib
+, buildDunePackage
+, tezos-stdlib
+, tezos-rpc-http
+, resto-cohttp-server
+, resto-acl
+, alcotest-lwt
+, tezos-test-helpers
+, tezos-base-test-helpers
+, cacert
+}:
+
+buildDunePackage {
+  pname = "tezos-rpc-http-server";
+  inherit (tezos-stdlib) version useDune2;
+  src = "${tezos-stdlib.base_src}/src/lib_rpc_http";
+
+  propagatedBuildInputs = [
+    tezos-rpc-http
+    resto-cohttp-server
+    resto-acl
+    cacert
+  ];
+
+  checkInputs = [
+    alcotest-lwt
+    tezos-test-helpers
+    tezos-base-test-helpers
+  ];
+
+  doCheck = true;
+
+  meta = tezos-stdlib.meta // {
+    description = "Tezos: library of auto-documented RPCs (http client)";
+  };
+}
diff --git a/pkgs/development/ocaml-modules/tezos/shell.nix b/pkgs/development/ocaml-modules/tezos/shell.nix
index cdf5ea663955..8e34ab17a21c 100644
--- a/pkgs/development/ocaml-modules/tezos/shell.nix
+++ b/pkgs/development/ocaml-modules/tezos/shell.nix
@@ -9,8 +9,6 @@
 , alcotest-lwt
 , qcheck-alcotest
 , tezos-base-test-helpers
-, tezos-embedded-protocol-demo-noops
-, tezos-protocol-plugin-alpha
 , tezos-test-helpers
 }:
 
@@ -31,12 +29,14 @@ buildDunePackage {
     alcotest-lwt
     qcheck-alcotest
     tezos-base-test-helpers
-    tezos-embedded-protocol-demo-noops
-    tezos-protocol-plugin-alpha
     tezos-test-helpers
+    # tezos-demo-noops.embedded-protocol
+    # tezos-alpha.protocol-plugin
   ];
 
-  doCheck = true;
+  # We're getting infinite recursion from the function that creates the protocol packages
+  # If we want to enable this we need to split that function again, but it seems worth it to skip this test
+  doCheck = false;
 
   meta = tezos-stdlib.meta // {
     description = "Tezos: descriptions of RPCs exported by `tezos-shell`";
diff --git a/pkgs/development/ocaml-modules/tezos/stdlib.nix b/pkgs/development/ocaml-modules/tezos/stdlib.nix
index 31dfd43b6153..a55c05ed6d06 100644
--- a/pkgs/development/ocaml-modules/tezos/stdlib.nix
+++ b/pkgs/development/ocaml-modules/tezos/stdlib.nix
@@ -16,12 +16,12 @@
 
 buildDunePackage rec {
   pname = "tezos-stdlib";
-  version = "11.0";
+  version = "11.1";
   base_src = fetchFromGitLab {
     owner = "tezos";
     repo = "tezos";
     rev = "v${version}";
-    sha256 = "uUYd1DxH2bdCQlevQt3oGxvg0ai5EiCD2mti5SiueU8=";
+    sha256 = "lkPiWE4Q4HBAtsXSl6ZESqJy4sPZh2rMHq7h6QZq0kU=";
   };
 
   src = "${base_src}/src/lib_stdlib";
diff --git a/pkgs/development/ocaml-modules/tezos/validator.nix b/pkgs/development/ocaml-modules/tezos/validator.nix
new file mode 100644
index 000000000000..b48828741287
--- /dev/null
+++ b/pkgs/development/ocaml-modules/tezos/validator.nix
@@ -0,0 +1,37 @@
+{ lib
+, buildDunePackage
+, tezos-stdlib
+, tezos-base
+, tezos-context
+, tezos-stdlib-unix
+, tezos-protocol-environment
+, tezos-protocol-updater
+, tezos-shell
+, tezos-shell-context
+, tezos-validation
+, lwt-exit
+}:
+
+buildDunePackage {
+  pname = "tezos-validator";
+  inherit (tezos-stdlib) version useDune2;
+  src = "${tezos-stdlib.base_src}/src/bin_validation";
+
+  propagatedBuildInputs = [
+    tezos-base
+    tezos-context
+    tezos-stdlib-unix
+    tezos-protocol-environment
+    tezos-protocol-updater
+    tezos-shell
+    tezos-shell-context
+    tezos-validation
+    lwt-exit
+  ];
+
+  doCheck = true;
+
+  meta = tezos-stdlib.meta // {
+    description = "Tezos: library for blocks validation";
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 0b45f117d7f3..01931d3466ad 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1298,8 +1298,25 @@ let
     tezos-client-base = callPackage ../development/ocaml-modules/tezos/client-base.nix { };
     tezos-context = callPackage ../development/ocaml-modules/tezos/context.nix { };
     tezos-crypto = callPackage ../development/ocaml-modules/tezos/crypto.nix { };
-    tezos-embedded-protocol-010-PtGRANAD = callPackage ../development/ocaml-modules/tezos/embedded-protocol-010-PtGRANAD.nix { };
-    tezos-embedded-protocol-demo-noops = callPackage ../development/ocaml-modules/tezos/embedded-protocol-demo-noops.nix { };
+
+    tezos-genesis = callPackage ../development/ocaml-modules/tezos/protocol-make.nix { protocol-name = "genesis"; };
+    tezos-genesis-carthagenet = callPackage ../development/ocaml-modules/tezos/protocol-make.nix { protocol-name = "genesis-carthagenet"; };
+    tezos-demo-counter = callPackage ../development/ocaml-modules/tezos/protocol-make.nix { protocol-name = "demo-counter"; };
+    tezos-demo-noops = callPackage ../development/ocaml-modules/tezos/protocol-make.nix { protocol-name = "demo-noops"; };
+    tezos-000-Ps9mPmXa = callPackage ../development/ocaml-modules/tezos/protocol-make.nix { protocol-name = "000-Ps9mPmXa"; };
+    tezos-001-PtCJ7pwo = callPackage ../development/ocaml-modules/tezos/protocol-make.nix { protocol-name = "001-PtCJ7pwo"; };
+    tezos-002-PsYLVpVv = callPackage ../development/ocaml-modules/tezos/protocol-make.nix { protocol-name = "002-PsYLVpVv"; };
+    tezos-003-PsddFKi3 = callPackage ../development/ocaml-modules/tezos/protocol-make.nix { protocol-name = "003-PsddFKi3"; };
+    tezos-004-Pt24m4xi = callPackage ../development/ocaml-modules/tezos/protocol-make.nix { protocol-name = "004-Pt24m4xi"; };
+    tezos-005-PsBABY5H = callPackage ../development/ocaml-modules/tezos/protocol-make.nix { protocol-name = "005-PsBABY5H"; };
+    tezos-005-PsBabyM1 = callPackage ../development/ocaml-modules/tezos/protocol-make.nix { protocol-name = "005-PsBabyM1"; };
+    tezos-006-PsCARTHA = callPackage ../development/ocaml-modules/tezos/protocol-make.nix { protocol-name = "006-PsCARTHA"; };
+    tezos-007-PsDELPH1 = callPackage ../development/ocaml-modules/tezos/protocol-make.nix { protocol-name = "007-PsDELPH1"; };
+    tezos-008-PtEdo2Zk = callPackage ../development/ocaml-modules/tezos/protocol-make.nix { protocol-name = "008-PtEdo2Zk"; };
+    tezos-009-PsFLoren = callPackage ../development/ocaml-modules/tezos/protocol-make.nix { protocol-name = "009-PsFLoren"; };
+    tezos-010-PtGRANAD = callPackage ../development/ocaml-modules/tezos/protocol-make.nix { protocol-name = "010-PtGRANAD"; };
+    tezos-011-PtHangz2 = callPackage ../development/ocaml-modules/tezos/protocol-make.nix { protocol-name = "011-PtHangz2"; };
+    tezos-alpha = callPackage ../development/ocaml-modules/tezos/protocol-make.nix { protocol-name = "alpha"; };
     tezos-error-monad = callPackage ../development/ocaml-modules/tezos/error-monad.nix { };
     tezos-event-logging = callPackage ../development/ocaml-modules/tezos/event-logging.nix { };
     tezos-event-logging-test-helpers = callPackage ../development/ocaml-modules/tezos/event-logging-test-helpers.nix { };
@@ -1313,25 +1330,18 @@ let
     tezos-mockup-registration = callPackage ../development/ocaml-modules/tezos/mockup-registration.nix { };
     tezos-p2p-services = callPackage ../development/ocaml-modules/tezos/p2p-services.nix { };
     tezos-p2p = callPackage ../development/ocaml-modules/tezos/p2p.nix { };
-    tezos-protocol-010-PtGRANAD = callPackage ../development/ocaml-modules/tezos/protocol-010-PtGRANAD.nix { };
-    tezos-protocol-010-PtGRANAD-parameters = callPackage ../development/ocaml-modules/tezos/protocol-010-PtGRANAD-parameters.nix { };
-    tezos-protocol-011-PtHangz2 = callPackage ../development/ocaml-modules/tezos/protocol-011-PtHangz2.nix { };
-    tezos-protocol-011-PtHangz2-parameters = callPackage ../development/ocaml-modules/tezos/protocol-011-PtHangz2-parameters.nix { };
-    tezos-protocol-alpha = callPackage ../development/ocaml-modules/tezos/protocol-alpha.nix { };
     tezos-protocol-compiler = callPackage ../development/ocaml-modules/tezos/protocol-compiler.nix { };
     tezos-protocol-demo-noops = callPackage ../development/ocaml-modules/tezos/protocol-demo-noops.nix { };
     tezos-protocol-environment-packer = callPackage ../development/ocaml-modules/tezos/protocol-environment-packer.nix { };
     tezos-protocol-environment-sigs = callPackage ../development/ocaml-modules/tezos/protocol-environment-sigs.nix { };
     tezos-protocol-environment-structs = callPackage ../development/ocaml-modules/tezos/protocol-environment-structs.nix { };
     tezos-protocol-environment = callPackage ../development/ocaml-modules/tezos/protocol-environment.nix { };
-    tezos-protocol-plugin-010-PtGRANAD = callPackage ../development/ocaml-modules/tezos/protocol-plugin-010-PtGRANAD.nix { };
-    tezos-protocol-plugin-011-PtHangz2 = callPackage ../development/ocaml-modules/tezos/protocol-plugin-011-PtHangz2.nix { };
-    tezos-protocol-plugin-alpha = callPackage ../development/ocaml-modules/tezos/protocol-plugin-alpha.nix { };
     tezos-protocol-updater = callPackage ../development/ocaml-modules/tezos/protocol-updater.nix { };
     tezos-proxy = callPackage ../development/ocaml-modules/tezos/proxy.nix { };
     tezos-requester = callPackage ../development/ocaml-modules/tezos/requester.nix { };
     tezos-rpc-http-client-unix = callPackage ../development/ocaml-modules/tezos/rpc-http-client-unix.nix { };
     tezos-rpc-http-client = callPackage ../development/ocaml-modules/tezos/rpc-http-client.nix { };
+    tezos-rpc-http-server = callPackage ../development/ocaml-modules/tezos/rpc-http-server.nix { };
     tezos-rpc-http = callPackage ../development/ocaml-modules/tezos/rpc-http.nix { };
     tezos-rpc = callPackage ../development/ocaml-modules/tezos/rpc.nix { };
     tezos-sapling = callPackage ../development/ocaml-modules/tezos/sapling.nix { };
@@ -1346,6 +1356,7 @@ let
     tezos-test-helpers = callPackage ../development/ocaml-modules/tezos/test-helpers.nix { };
     tezos-store = callPackage ../development/ocaml-modules/tezos/store.nix { };
     tezos-validation = callPackage ../development/ocaml-modules/tezos/validation.nix { };
+    tezos-validator = callPackage ../development/ocaml-modules/tezos/validator.nix { };
     tezos-version = callPackage ../development/ocaml-modules/tezos/version.nix { };
     tezos-workers = callPackage ../development/ocaml-modules/tezos/workers.nix { };
 
