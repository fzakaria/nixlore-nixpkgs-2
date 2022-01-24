From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlformat-rpc: init at 0.20.0
Date: Mon, 24 Jan 2022 07:49:58 +0000
Message-ID: <156448.patch.0155c71685c9@nixpkgs.nixlore.dev>
In-Reply-To: <156448@nixpkgs.nixlore.dev>
References: <156448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156448/commits/0155c71685c997eb4cd5b622aed9472d3f6bc800
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/ocaml/ocamlformat-rpc/default.nix   | 16 ++++++
 .../tools/ocaml/ocamlformat-rpc/generic.nix   | 54 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 3 files changed, 74 insertions(+)
 create mode 100644 pkgs/development/tools/ocaml/ocamlformat-rpc/default.nix
 create mode 100644 pkgs/development/tools/ocaml/ocamlformat-rpc/generic.nix

diff --git a/pkgs/development/tools/ocaml/ocamlformat-rpc/default.nix b/pkgs/development/tools/ocaml/ocamlformat-rpc/default.nix
new file mode 100644
index 000000000000..0580bd3ad234
--- /dev/null
+++ b/pkgs/development/tools/ocaml/ocamlformat-rpc/default.nix
@@ -0,0 +1,16 @@
+{ callPackage }:
+
+
+let mkocamlformat-rpc = callPackage ./generic.nix; in
+
+rec {
+  ocamlformat-rpc_0_20_0 = mkocamlformat-rpc {
+    version = "0.20.0";
+  };
+
+  ocamlformat-rpc_0_20_1 = mkocamlformat-rpc {
+    version = "0.20.1";
+  };
+
+  ocamlformat-rpc = ocamlformat-rpc_0_20_1;
+}
diff --git a/pkgs/development/tools/ocaml/ocamlformat-rpc/generic.nix b/pkgs/development/tools/ocaml/ocamlformat-rpc/generic.nix
new file mode 100644
index 000000000000..7bd74ec48a12
--- /dev/null
+++ b/pkgs/development/tools/ocaml/ocamlformat-rpc/generic.nix
@@ -0,0 +1,54 @@
+{ lib, fetchurl, fetchzip, ocaml-ng
+, version
+, tarballName ? "ocamlformat-${version}.tbz",
+}:
+
+let src =
+  fetchurl {
+    url = "https://github.com/ocaml-ppx/ocamlformat/releases/download/${version}/${tarballName}";
+    sha256 = {
+      "0.20.0" = "sha256-JtmNCgwjbCyUE4bWqdH5Nc2YSit+rekwS43DcviIfgk=";
+      "0.20.1" = "sha256-fTpRZFQW+ngoc0T6A69reEUAZ6GmHkeQvxspd5zRAjU=";
+    }."${version}";
+  };
+  ocamlPackages = ocaml-ng.ocamlPackages;
+in
+
+with ocamlPackages;
+
+buildDunePackage {
+  pname = "ocamlformat-rpc";
+  inherit src version;
+
+  minimumOCamlVersion = "4.08";
+
+  useDune2 = true;
+
+  buildInputs = [
+    ocamlformat-rpc-lib
+    base
+    cmdliner
+    dune-build-info
+    either
+    fix
+    fpath
+    menhir
+    menhirLib
+    menhirSdk
+    ocaml-version
+    ocp-indent
+    (if version == "0.20.0" then odoc-parser.override { version = "0.9.0"; } else odoc-parser)
+    re
+    stdio
+    uuseg
+    uutf
+  ];
+
+  meta = {
+    homepage = "https://github.com/ocaml-ppx/ocamlformat";
+    description = "Auto-formatter for OCaml code, RPC interface";
+    maintainers = [ lib.maintainers.ulrikstrid ];
+    license = lib.licenses.mit;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 87a04b56c607..733405dda377 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12850,6 +12850,10 @@ with pkgs;
     ocamlformat_0_15_1 ocamlformat_0_16_0 ocamlformat_0_17_0 ocamlformat_0_18_0
     ocamlformat_0_19_0 ocamlformat_0_20_0 ocamlformat_0_20_1;
 
+  inherit (callPackage ../development/tools/ocaml/ocamlformat-rpc { })
+    ocamlformat-rpc # latest version
+    ocamlformat-rpc_0_20_0 ocamlformat-rpc_0_20_1;
+
   orc = callPackage ../development/compilers/orc { };
 
   orocos-kdl = callPackage ../development/libraries/orocos-kdl { };
