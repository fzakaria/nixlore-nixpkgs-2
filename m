From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/68] ocamlPackages.ppx_irmin: 2.9.1 -> 3.2.2 ocamlPackages.irmin-tezos: init at 3.2.2 ocamlPackages.irmin-layers: removed
Date: Mon, 01 Aug 2022 01:26:25 +0000
Message-ID: <184394.patch.636e2824491f@nixpkgs.nixlore.dev>
In-Reply-To: <184394@nixpkgs.nixlore.dev>
References: <184394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184394/commits/636e2824491f483ba7774701a078d34046101738
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/irmin/default.nix           |  8 ++++--
 pkgs/development/ocaml-modules/irmin/fs.nix   |  4 +--
 pkgs/development/ocaml-modules/irmin/git.nix  |  7 +++--
 pkgs/development/ocaml-modules/irmin/http.nix | 22 +++++++++++----
 .../ocaml-modules/irmin/layers.nix            | 18 ------------
 pkgs/development/ocaml-modules/irmin/pack.nix |  4 +--
 pkgs/development/ocaml-modules/irmin/ppx.nix  | 13 +++++++--
 pkgs/development/ocaml-modules/irmin/test.nix |  4 +--
 .../development/ocaml-modules/irmin/tezos.nix | 28 +++++++++++++++++++
 pkgs/development/ocaml-modules/irmin/unix.nix | 10 ++++---
 10 files changed, 76 insertions(+), 42 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/irmin/layers.nix
 create mode 100644 pkgs/development/ocaml-modules/irmin/tezos.nix

diff --git a/pkgs/development/ocaml-modules/irmin/default.nix b/pkgs/development/ocaml-modules/irmin/default.nix
index 447024f6e120..f6ee3bfaa026 100644
--- a/pkgs/development/ocaml-modules/irmin/default.nix
+++ b/pkgs/development/ocaml-modules/irmin/default.nix
@@ -1,6 +1,6 @@
 { lib, buildDunePackage
-, astring, digestif, fmt, jsonm, logs, ocaml_lwt, ocamlgraph, uri
-, repr, ppx_irmin, bheap, uutf
+, astring, digestif, fmt, jsonm, logs, lwt, ocamlgraph, uri
+, repr, ppx_irmin, bheap, uutf, mtime, bigstringaf, hex
 }:
 
 buildDunePackage {
@@ -17,13 +17,15 @@ buildDunePackage {
     fmt
     jsonm
     logs
-    ocaml_lwt
+    lwt
     ocamlgraph
     uri
     repr
     bheap
     ppx_irmin
     uutf
+    mtime
+    bigstringaf
   ];
 
   # circular dependency on irmin-mem
diff --git a/pkgs/development/ocaml-modules/irmin/fs.nix b/pkgs/development/ocaml-modules/irmin/fs.nix
index 0e9596751b82..3f5fde0a2094 100644
--- a/pkgs/development/ocaml-modules/irmin/fs.nix
+++ b/pkgs/development/ocaml-modules/irmin/fs.nix
@@ -1,4 +1,4 @@
-{ lib, buildDunePackage, irmin, irmin-test }:
+{ lib, buildDunePackage, irmin, irmin-test, astring, logs, lwt }:
 
 buildDunePackage rec {
 
@@ -6,7 +6,7 @@ buildDunePackage rec {
 
   inherit (irmin) version src;
 
-  propagatedBuildInputs = [ irmin ];
+  propagatedBuildInputs = [ irmin astring logs lwt];
 
   useDune2 = true;
 
diff --git a/pkgs/development/ocaml-modules/irmin/git.nix b/pkgs/development/ocaml-modules/irmin/git.nix
index d477c932928e..27c44d74a85a 100644
--- a/pkgs/development/ocaml-modules/irmin/git.nix
+++ b/pkgs/development/ocaml-modules/irmin/git.nix
@@ -1,6 +1,6 @@
 { lib, buildDunePackage
-, git, irmin, irmin-test, ppx_irmin, git-cohttp-unix, git-unix
-, digestif, cstruct, fmt, astring, fpath, logs, lwt, uri
+, git, irmin, irmin-test, ppx_irmin, git-unix
+, digestif, cstruct, fmt, astring, fpath, logs, lwt, uri, mimic
 , mtime, alcotest, cacert
 }:
 
@@ -24,9 +24,10 @@ buildDunePackage {
     logs
     lwt
     uri
+    mimic
   ];
 
-  checkInputs = [ mtime alcotest git-cohttp-unix git-unix irmin-test cacert ];
+  checkInputs = [ mtime alcotest git-unix irmin-test cacert ];
 
   doCheck = true;
 
diff --git a/pkgs/development/ocaml-modules/irmin/http.nix b/pkgs/development/ocaml-modules/irmin/http.nix
index 7bfae9982021..45c9ce16c590 100644
--- a/pkgs/development/ocaml-modules/irmin/http.nix
+++ b/pkgs/development/ocaml-modules/irmin/http.nix
@@ -1,6 +1,6 @@
-{ lib, buildDunePackage, cohttp-lwt, irmin, webmachine
-, checkseum, git-unix, irmin-git, irmin-test, digestif, git-cohttp-unix
-, cacert
+{ lib, buildDunePackage, cohttp-lwt, cohttp-lwt-unix, irmin, webmachine
+, checkseum, git-unix, irmin-git, irmin-test, digestif, astring
+, cohttp, fmt, jsonm, logs, lwt, uri, cacert
 }:
 
 buildDunePackage rec {
@@ -11,10 +11,22 @@ buildDunePackage rec {
 
   useDune2 = true;
 
-  propagatedBuildInputs = [ cohttp-lwt irmin webmachine ];
+  propagatedBuildInputs = [
+    cohttp-lwt
+    irmin
+    webmachine
+    astring
+    cohttp
+    fmt
+    jsonm
+    logs
+    lwt
+    uri
+    cacert
+  ];
 
   checkInputs = [
-    digestif checkseum git-cohttp-unix git-unix irmin-git irmin-test cacert
+    irmin-git irmin-test git-unix digestif cohttp-lwt-unix
   ];
 
   doCheck = true;
diff --git a/pkgs/development/ocaml-modules/irmin/layers.nix b/pkgs/development/ocaml-modules/irmin/layers.nix
deleted file mode 100644
index 40410b004ae7..000000000000
--- a/pkgs/development/ocaml-modules/irmin/layers.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-{ buildDunePackage, irmin, mtime, logs, lwt }:
-
-buildDunePackage {
-  pname = "irmin-layers";
-
-  inherit (irmin) version src useDune2;
-
-  propagatedBuildInputs = [
-    irmin
-    mtime
-    logs
-    lwt
-  ];
-
-  meta = irmin.meta // {
-    description = "Combine different Irmin stores into a single, layered store";
-  };
-}
diff --git a/pkgs/development/ocaml-modules/irmin/pack.nix b/pkgs/development/ocaml-modules/irmin/pack.nix
index 12934007cf14..58eac9b97fec 100644
--- a/pkgs/development/ocaml-modules/irmin/pack.nix
+++ b/pkgs/development/ocaml-modules/irmin/pack.nix
@@ -1,5 +1,5 @@
 { lib, buildDunePackage
-, alcotest-lwt, index, irmin, irmin-layers, irmin-test, ocaml_lwt, fpath, optint
+, alcotest-lwt, index, irmin, irmin-test, ocaml_lwt, fpath, optint
 }:
 
 buildDunePackage rec {
@@ -12,7 +12,7 @@ buildDunePackage rec {
   useDune2 = true;
 
   buildInputs = [ fpath ];
-  propagatedBuildInputs = [ index irmin irmin-layers ocaml_lwt optint ];
+  propagatedBuildInputs = [ index irmin ocaml_lwt optint ];
 
   checkInputs = [ alcotest-lwt irmin-test ];
 
diff --git a/pkgs/development/ocaml-modules/irmin/ppx.nix b/pkgs/development/ocaml-modules/irmin/ppx.nix
index 2eecc3a1e5e6..02cdcddf6ecf 100644
--- a/pkgs/development/ocaml-modules/irmin/ppx.nix
+++ b/pkgs/development/ocaml-modules/irmin/ppx.nix
@@ -1,12 +1,12 @@
-{ lib, fetchurl, buildDunePackage, ppxlib, ppx_repr }:
+{ lib, fetchurl, buildDunePackage, ppxlib, ppx_repr, logs, fmt, bisect_ppx }:
 
 buildDunePackage rec {
   pname = "ppx_irmin";
-  version = "2.9.1";
+  version = "3.3.2";
 
   src = fetchurl {
     url = "https://github.com/mirage/irmin/releases/download/${version}/irmin-${version}.tbz";
-    sha256 = "10r7j4z4gx3dp48lavjhpb1cam27n6ch751amslb0drphy53l00n";
+    sha256 = "1zx6w7y5p0ad68lb1940f6bchy5xs8r1qdfbavp5xcy27p67xa4m";
   };
 
   minimumOCamlVersion = "4.08";
@@ -16,6 +16,13 @@ buildDunePackage rec {
   propagatedBuildInputs = [
     ppx_repr
     ppxlib
+    logs
+  ];
+
+  doCheck = true;
+
+  checkInputs = [
+    fmt
   ];
 
   meta = {
diff --git a/pkgs/development/ocaml-modules/irmin/test.nix b/pkgs/development/ocaml-modules/irmin/test.nix
index 90141d925e6f..f299c86625e5 100644
--- a/pkgs/development/ocaml-modules/irmin/test.nix
+++ b/pkgs/development/ocaml-modules/irmin/test.nix
@@ -1,5 +1,5 @@
 { buildDunePackage
-, alcotest, cmdliner, irmin, metrics-unix, mtime, irmin-layers
+, alcotest, cmdliner_1_1, irmin, metrics-unix, mtime
 }:
 
 buildDunePackage {
@@ -11,7 +11,7 @@ buildDunePackage {
   useDune2 = true;
 
   propagatedBuildInputs = [
-    alcotest cmdliner irmin metrics-unix mtime irmin-layers
+    alcotest cmdliner_1_1 irmin metrics-unix mtime
   ];
 
   meta = irmin.meta // {
diff --git a/pkgs/development/ocaml-modules/irmin/tezos.nix b/pkgs/development/ocaml-modules/irmin/tezos.nix
new file mode 100644
index 000000000000..bcbb3655a8fd
--- /dev/null
+++ b/pkgs/development/ocaml-modules/irmin/tezos.nix
@@ -0,0 +1,28 @@
+{ buildDunePackage
+, irmin, irmin-pack, ppx_irmin, tezos-base58
+, digestif, cmdliner_1_1, fmt, yojson
+, alcotest, hex, fpath, irmin-test
+}:
+
+buildDunePackage {
+
+  pname = "irmin-tezos";
+
+  inherit (irmin) version src;
+
+  useDune2 = true;
+
+  propagatedBuildInputs = [
+    irmin irmin-pack ppx_irmin tezos-base58 digestif cmdliner_1_1 fmt yojson
+  ];
+
+  doCheck = true;
+  checkInputs = [
+    alcotest hex fpath irmin-test
+  ];
+
+  meta = irmin.meta // {
+    description = "Irmin implementation of the Tezos context hash specification";
+  };
+
+}
diff --git a/pkgs/development/ocaml-modules/irmin/unix.nix b/pkgs/development/ocaml-modules/irmin/unix.nix
index 2906e77b1b6f..3354bb5affbf 100644
--- a/pkgs/development/ocaml-modules/irmin/unix.nix
+++ b/pkgs/development/ocaml-modules/irmin/unix.nix
@@ -1,7 +1,8 @@
 { lib, buildDunePackage
-, checkseum, cmdliner, git-unix, git-cohttp-unix, yaml, fpath
+, checkseum, cmdliner_1_1, git-unix, yaml, fpath
 , irmin, irmin-fs, irmin-git, irmin-graphql, irmin-http
-, irmin-pack, irmin-watcher, irmin-test, cacert
+, irmin-pack, irmin-watcher, irmin-test, cacert, irmin-tezos
+, conduit-lwt-unix, cohttp-lwt-unix, mdx
 }:
 
 buildDunePackage rec {
@@ -13,9 +14,10 @@ buildDunePackage rec {
   useDune2 = true;
 
   propagatedBuildInputs = [
-    checkseum cmdliner git-unix yaml fpath
+    checkseum cmdliner_1_1 git-unix yaml fpath
     irmin irmin-fs irmin-git irmin-graphql irmin-http
-    irmin-pack irmin-watcher git-cohttp-unix
+    irmin-pack irmin-watcher irmin-tezos conduit-lwt-unix
+    cohttp-lwt-unix mdx
   ];
 
   checkInputs = [
