From: "Victor Freire" <victor@freire.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlformat: remove package declarations
Date: Fri, 03 Jun 2022 02:41:13 +0000
Message-ID: <176039.patch.cd3d6f21b44b@nixpkgs.nixlore.dev>
In-Reply-To: <176039@nixpkgs.nixlore.dev>
References: <176039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176039/commits/cd3d6f21b44b106921aa4e3a41595a44702487c6
X-GitHub-Login: ratsclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/ocaml/ocamlformat/default.nix       | 77 +++++++++++++------
 .../tools/ocaml/ocamlformat/generic.nix       | 64 ---------------
 pkgs/top-level/aliases.nix                    |  5 ++
 pkgs/top-level/all-packages.nix               |  5 +-
 4 files changed, 61 insertions(+), 90 deletions(-)
 delete mode 100644 pkgs/development/tools/ocaml/ocamlformat/generic.nix

diff --git a/pkgs/development/tools/ocaml/ocamlformat/default.nix b/pkgs/development/tools/ocaml/ocamlformat/default.nix
index 84d3b850a5ff..82e49c7d2371 100644
--- a/pkgs/development/tools/ocaml/ocamlformat/default.nix
+++ b/pkgs/development/tools/ocaml/ocamlformat/default.nix
@@ -1,31 +1,64 @@
-{ lib, fetchurl, fetchzip, callPackage }:
+{ lib, fetchurl, fetchzip, ocaml-ng
+, version ? "0.22.4"
+, tarballName ? "ocamlformat-${version}.tbz",
+}:
 
-let mkOCamlformat = callPackage ./generic.nix; in
+let src =
+  fetchurl {
+    url = "https://github.com/ocaml-ppx/ocamlformat/releases/download/${version}/${tarballName}";
+    sha256 = {
+      "0.19.0" = "0ihgwl7d489g938m1jvgx8azdgq9f5np5mzqwwya797hx2m4dz32";
+      "0.20.0" = "sha256-JtmNCgwjbCyUE4bWqdH5Nc2YSit+rekwS43DcviIfgk=";
+      "0.20.1" = "sha256-fTpRZFQW+ngoc0T6A69reEUAZ6GmHkeQvxspd5zRAjU=";
+      "0.21.0" = "sha256-KhgX9rxYH/DM6fCqloe4l7AnJuKrdXSe6Y1XY3BXMy0=";
+      "0.22.4" = "sha256-61TeK4GsfMLmjYGn3ICzkagbc3/Po++Wnqkb2tbJwGA=";
+    }."${version}";
+  };
+  ocamlPackages = ocaml-ng.ocamlPackages;
+in
 
-# Older versions should be removed when their usage decrease
-# This script scraps Github looking for OCamlformat's options and versions usage:
-#  https://gist.github.com/Julow/110dc94308d6078225e0665e3eccd433
+with ocamlPackages;
 
-rec {
-  ocamlformat_0_19_0 = mkOCamlformat {
-    version = "0.19.0";
-  };
+buildDunePackage {
+  pname = "ocamlformat";
+  inherit src version;
 
-  ocamlformat_0_20_0 = mkOCamlformat {
-    version = "0.20.0";
-  };
+  minimumOCamlVersion = "4.08";
 
-  ocamlformat_0_20_1 = mkOCamlformat {
-    version = "0.20.1";
-  };
+  useDune2 = true;
 
-  ocamlformat_0_21_0 = mkOCamlformat {
-    version = "0.21.0";
-  };
+  strictDeps = true;
 
-  ocamlformat_0_22_4 = mkOCamlformat {
-    version = "0.22.4";
-  };
+  nativeBuildInputs = [
+    menhir
+  ];
 
-  ocamlformat = ocamlformat_0_22_4;
+  buildInputs = [
+    base
+    dune-build-info
+    fix
+    fpath
+    menhirLib
+    menhirSdk
+    ocp-indent
+    re
+    stdio
+    uuseg
+    uutf
+  ]
+  ++ lib.optionals (lib.versionAtLeast version "0.20.0") [ ocaml-version either ]
+  ++ (if lib.versionAtLeast version "0.20.1"
+      then [ odoc-parser ]
+      else [ (odoc-parser.override { version = "0.9.0"; }) ])
+  ++ (if lib.versionAtLeast version "0.21.0"
+      then [ cmdliner_1_1 ]
+      else [ cmdliner_1_0 ])
+  ++ lib.optionals (lib.versionAtLeast version "0.22.4") [ csexp ];
+
+  meta = {
+    homepage = "https://github.com/ocaml-ppx/ocamlformat";
+    description = "Auto-formatter for OCaml code";
+    maintainers = [ lib.maintainers.Zimmi48 lib.maintainers.marsam ];
+    license = lib.licenses.mit;
+  };
 }
diff --git a/pkgs/development/tools/ocaml/ocamlformat/generic.nix b/pkgs/development/tools/ocaml/ocamlformat/generic.nix
deleted file mode 100644
index 97cc9699920b..000000000000
--- a/pkgs/development/tools/ocaml/ocamlformat/generic.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{ lib, fetchurl, fetchzip, ocaml-ng
-, version
-, tarballName ? "ocamlformat-${version}.tbz",
-}:
-
-let src =
-  fetchurl {
-    url = "https://github.com/ocaml-ppx/ocamlformat/releases/download/${version}/${tarballName}";
-    sha256 = {
-      "0.19.0" = "0ihgwl7d489g938m1jvgx8azdgq9f5np5mzqwwya797hx2m4dz32";
-      "0.20.0" = "sha256-JtmNCgwjbCyUE4bWqdH5Nc2YSit+rekwS43DcviIfgk=";
-      "0.20.1" = "sha256-fTpRZFQW+ngoc0T6A69reEUAZ6GmHkeQvxspd5zRAjU=";
-      "0.21.0" = "sha256-KhgX9rxYH/DM6fCqloe4l7AnJuKrdXSe6Y1XY3BXMy0=";
-      "0.22.4" = "sha256-61TeK4GsfMLmjYGn3ICzkagbc3/Po++Wnqkb2tbJwGA=";
-    }."${version}";
-  };
-  ocamlPackages = ocaml-ng.ocamlPackages;
-in
-
-with ocamlPackages;
-
-buildDunePackage {
-  pname = "ocamlformat";
-  inherit src version;
-
-  minimumOCamlVersion = "4.08";
-
-  useDune2 = true;
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    menhir
-  ];
-
-  buildInputs = [
-    base
-    dune-build-info
-    fix
-    fpath
-    menhirLib
-    menhirSdk
-    ocp-indent
-    re
-    stdio
-    uuseg
-    uutf
-  ]
-  ++ lib.optionals (lib.versionAtLeast version "0.20.0") [ ocaml-version either ]
-  ++ (if lib.versionAtLeast version "0.20.1"
-      then [ odoc-parser ]
-      else [ (odoc-parser.override { version = "0.9.0"; }) ])
-  ++ (if lib.versionAtLeast version "0.21.0"
-      then [ cmdliner_1_1 ]
-      else [ cmdliner_1_0 ])
-  ++ lib.optionals (lib.versionAtLeast version "0.22.4") [ csexp ];
-
-  meta = {
-    homepage = "https://github.com/ocaml-ppx/ocamlformat";
-    description = "Auto-formatter for OCaml code";
-    maintainers = [ lib.maintainers.Zimmi48 lib.maintainers.marsam ];
-    license = lib.licenses.mit;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 7bfc9bfdc649..5dae266589e1 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1515,6 +1515,11 @@ mapAliases ({
   ocamlformat_0_16_0 = throw "ocamlformat_0_16_0 has been removed in favor of newer versions"; # Added 2022-06-01
   ocamlformat_0_17_0 = throw "ocamlformat_0_17_0 has been removed in favor of newer versions"; # Added 2022-06-01
   ocamlformat_0_18_0 = throw "ocamlformat_0_18_0 has been removed in favor of newer versions"; # Added 2022-06-01
+  ocamlformat_0_19_0 = ocamlformat.override { version = "0.19.0"; }; # Added 2022-06-02
+  ocamlformat_0_20_0 = ocamlformat.override { version = "0.20.0"; }; # Added 2022-06-02
+  ocamlformat_0_20_1 = ocamlformat.override { version = "0.20.1"; }; # Added 2022-06-02
+  ocamlformat_0_21_0 = ocamlformat.override { version = "0.21.0"; }; # Added 2022-06-02
+  ocamlformat_0_22_4 = ocamlformat.override { version = "0.22.4"; }; # Added 2022-06-02
 
   zabbix44 = throw ''
     Zabbix 4.4 is end of life. For details on upgrading to Zabbix 5.0 look at
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 24744e9eefd4..41411c41090e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13584,10 +13584,7 @@ with pkgs;
 
   ocaml-crunch = ocamlPackages.crunch.bin;
 
-  inherit (callPackage ../development/tools/ocaml/ocamlformat { })
-    ocamlformat # latest version
-    ocamlformat_0_19_0 ocamlformat_0_20_0 ocamlformat_0_20_1 ocamlformat_0_21_0
-    ocamlformat_0_22_4;
+  ocamlformat =  callPackage ../development/tools/ocaml/ocamlformat { };
 
   orc = callPackage ../development/compilers/orc { };
 
