From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/46] ocamlPackages.io-page: 2.3.0 -> 3.0.0
Date: Thu, 24 Mar 2022 17:37:14 +0000
Message-ID: <165661.patch.46271f319238@nixpkgs.nixlore.dev>
In-Reply-To: <165661@nixpkgs.nixlore.dev>
References: <165661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165661/commits/46271f319238a8f2a7e7d046ba2bde579250b2fd
X-GitHub-Login: StridBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/io-page/default.nix           |  6 +++---
 pkgs/development/ocaml-modules/io-page/unix.nix | 17 -----------------
 .../mirage-block-ramdisk/default.nix            |  4 ++--
 .../ocaml-modules/mirage-block-unix/default.nix |  4 ++--
 .../ocaml-modules/mirage-unix/default.nix       | 12 +++++-------
 pkgs/development/ocaml-modules/wodan/irmin.nix  |  4 ++--
 pkgs/development/ocaml-modules/wodan/unix.nix   |  4 ++--
 pkgs/top-level/ocaml-packages.nix               |  2 --
 8 files changed, 16 insertions(+), 37 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/io-page/unix.nix

diff --git a/pkgs/development/ocaml-modules/io-page/default.nix b/pkgs/development/ocaml-modules/io-page/default.nix
index 9685e27d0b8a..c39dc0e99146 100644
--- a/pkgs/development/ocaml-modules/io-page/default.nix
+++ b/pkgs/development/ocaml-modules/io-page/default.nix
@@ -2,14 +2,14 @@
 
 buildDunePackage rec {
   pname = "io-page";
-  version = "2.3.0";
+  version = "3.0.0";
 
   useDune2 = true;
   minimumOCamlVersion = "4.02.3";
 
   src = fetchurl {
-    url = "https://github.com/mirage/${pname}/releases/download/v${version}/${pname}-v${version}.tbz";
-    sha256 = "1hx27pwf419hrhwaw9cphbnl8akz8yy73hqj49l15g2k7shah1cn";
+    url = "https://github.com/mirage/${pname}/releases/download/v${version}/${pname}-${version}.tbz";
+    sha256 = "sha256-DjbKdNkFa6YQgJDLmLsuvyrweb4/TNvqAiggcj/3hu4=";
   };
 
   propagatedBuildInputs = [ cstruct bigarray-compat ];
diff --git a/pkgs/development/ocaml-modules/io-page/unix.nix b/pkgs/development/ocaml-modules/io-page/unix.nix
deleted file mode 100644
index 843451b30866..000000000000
--- a/pkgs/development/ocaml-modules/io-page/unix.nix
+++ /dev/null
@@ -1,17 +0,0 @@
-{ lib, buildDunePackage, io-page, cstruct, ounit }:
-
-buildDunePackage {
-  pname = "io-page-unix";
-
-  inherit (io-page) version src useDune2 minimumOCamlVersion;
-
-  propagatedBuildInputs = [ cstruct io-page ];
-  checkInputs = [ ounit ];
-  doCheck = true;
-
-  meta = with lib; {
-    inherit (io-page.meta) homepage license;
-    description = "Support for efficient handling of I/O memory pages on Unix";
-    maintainers = [ maintainers.sternenseemann ];
-  };
-}
diff --git a/pkgs/development/ocaml-modules/mirage-block-ramdisk/default.nix b/pkgs/development/ocaml-modules/mirage-block-ramdisk/default.nix
index afbefb313a89..13d8352c19d1 100644
--- a/pkgs/development/ocaml-modules/mirage-block-ramdisk/default.nix
+++ b/pkgs/development/ocaml-modules/mirage-block-ramdisk/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchurl, buildDunePackage, io-page, io-page-unix, mirage-block, alcotest
+{ lib, fetchurl, buildDunePackage, io-page, mirage-block, alcotest
 , mirage-block-combinators }:
 
 buildDunePackage rec {
@@ -25,7 +25,7 @@ buildDunePackage rec {
   propagatedBuildInputs = [ io-page mirage-block ];
 
   doCheck = true;
-  checkInputs = [ alcotest io-page-unix mirage-block-combinators ];
+  checkInputs = [ alcotest io-page mirage-block-combinators ];
 
   meta = with lib; {
     description = "In-memory BLOCK device for MirageOS";
diff --git a/pkgs/development/ocaml-modules/mirage-block-unix/default.nix b/pkgs/development/ocaml-modules/mirage-block-unix/default.nix
index a24c4c9e821f..2ff51ecf1fb2 100644
--- a/pkgs/development/ocaml-modules/mirage-block-unix/default.nix
+++ b/pkgs/development/ocaml-modules/mirage-block-unix/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchurl, buildDunePackage, cstruct-lwt, diet, io-page-unix, logs
+{ lib, fetchurl, buildDunePackage, cstruct-lwt, diet, io-page, logs
 , mirage-block, ounit, rresult, uri }:
 
 buildDunePackage rec {
@@ -18,7 +18,7 @@ buildDunePackage rec {
   propagatedBuildInputs = [ cstruct-lwt logs mirage-block rresult uri ];
 
   doCheck = true;
-  checkInputs = [ diet io-page-unix ounit ];
+  checkInputs = [ diet io-page ounit ];
 
   meta = with lib; {
     description = "MirageOS disk block driver for Unix";
diff --git a/pkgs/development/ocaml-modules/mirage-unix/default.nix b/pkgs/development/ocaml-modules/mirage-unix/default.nix
index 1e6dc0ef144f..0c7fe10246b8 100644
--- a/pkgs/development/ocaml-modules/mirage-unix/default.nix
+++ b/pkgs/development/ocaml-modules/mirage-unix/default.nix
@@ -1,17 +1,15 @@
-{ lib, buildDunePackage, fetchurl, ocaml_lwt, duration, mirage-runtime, io-page-unix }:
+{ lib, buildDunePackage, fetchurl, lwt, duration, mirage-runtime, io-page }:
 
 buildDunePackage rec {
   pname = "mirage-unix";
-  version = "4.0.0";
-
-  useDune2 = true;
+  version = "5.0.0";
 
   src = fetchurl {
-    url = "https://github.com/mirage/${pname}/releases/download/v${version}/${pname}-v${version}.tbz";
-    sha256 = "0kyd83bkpjhn382b4mw3a4325xr8vms78znxqvifpcyfvfnlx7hj";
+    url = "https://github.com/mirage/${pname}/releases/download/v${version}/${pname}-${version}.tbz";
+    sha256 = "sha256-gQ16af73ebsg131d+DqUy7iKzdlWrxp2aczQJ4T8Hps=";
   };
 
-  propagatedBuildInputs = [ ocaml_lwt duration mirage-runtime io-page-unix ];
+  propagatedBuildInputs = [ lwt duration mirage-runtime io-page ];
   doCheck = true;
 
   meta = with lib; {
diff --git a/pkgs/development/ocaml-modules/wodan/irmin.nix b/pkgs/development/ocaml-modules/wodan/irmin.nix
index 86064d887dbb..4a8c56199c37 100644
--- a/pkgs/development/ocaml-modules/wodan/irmin.nix
+++ b/pkgs/development/ocaml-modules/wodan/irmin.nix
@@ -1,4 +1,4 @@
-{ lib, buildDunePackage, io-page-unix, irmin-chunk, irmin-git, irmin-unix
+{ lib, buildDunePackage, io-page, irmin-chunk, irmin-git, irmin-unix
 , mirage-block-ramdisk, mirage-block-unix, wodan }:
 
 buildDunePackage rec {
@@ -6,7 +6,7 @@ buildDunePackage rec {
   inherit (wodan) version src useDune2;
 
   propagatedBuildInputs = [
-    io-page-unix
+    io-page
     irmin-chunk
     irmin-git
     irmin-unix
diff --git a/pkgs/development/ocaml-modules/wodan/unix.nix b/pkgs/development/ocaml-modules/wodan/unix.nix
index 9b9cd841e0f1..5d8289132cb9 100644
--- a/pkgs/development/ocaml-modules/wodan/unix.nix
+++ b/pkgs/development/ocaml-modules/wodan/unix.nix
@@ -1,5 +1,5 @@
 { lib, buildDunePackage, base64, benchmark, csv, cmdliner, wodan, afl-persistent
-, io-page-unix, mirage-block-ramdisk, mirage-block-unix }:
+, io-page, mirage-block-ramdisk, mirage-block-unix }:
 
 buildDunePackage rec {
   outputs = [ "bin" "out" ];
@@ -12,7 +12,7 @@ buildDunePackage rec {
     benchmark
     cmdliner
     csv
-    io-page-unix
+    io-page
     mirage-block-ramdisk
     mirage-block-unix
     wodan
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 9be943243361..9284f7eaadb9 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -542,8 +542,6 @@ let
 
     io-page = callPackage ../development/ocaml-modules/io-page { };
 
-    io-page-unix = callPackage ../development/ocaml-modules/io-page/unix.nix { };
-
     ipaddr = callPackage ../development/ocaml-modules/ipaddr { };
 
     ipaddr-cstruct = callPackage ../development/ocaml-modules/ipaddr/cstruct.nix { };
