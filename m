From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/46] ocamlPackages.irmin: 2.9.1 -> 3.2.1
Date: Thu, 24 Mar 2022 17:36:58 +0000
Message-ID: <165661.patch.5ef21f600315@nixpkgs.nixlore.dev>
In-Reply-To: <165661@nixpkgs.nixlore.dev>
References: <165661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165661/commits/5ef21f600315001c6986279f297fcce96b69c251
X-GitHub-Login: StridBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/ocaml-modules/irmin/chunk.nix |  4 +-
 .../ocaml-modules/irmin/containers.nix        |  7 ++-
 .../ocaml-modules/irmin/default.nix           |  6 +--
 pkgs/development/ocaml-modules/irmin/fs.nix   |  5 +--
 pkgs/development/ocaml-modules/irmin/git.nix  | 11 +++--
 .../ocaml-modules/irmin/graphql.nix           |  5 ++-
 pkgs/development/ocaml-modules/irmin/http.nix |  9 ++--
 .../ocaml-modules/irmin/layers.nix            | 18 --------
 .../ocaml-modules/irmin/mirage-git.nix        |  2 +-
 .../ocaml-modules/irmin/mirage-graphql.nix    |  2 +-
 .../ocaml-modules/irmin/mirage.nix            |  2 +-
 pkgs/development/ocaml-modules/irmin/pack.nix |  8 ++--
 pkgs/development/ocaml-modules/irmin/ppx.nix  |  9 ++--
 pkgs/development/ocaml-modules/irmin/test.nix | 32 +++++++++++---
 .../development/ocaml-modules/irmin/tezos.nix | 43 +++++++++++++++++++
 pkgs/development/ocaml-modules/irmin/unix.nix | 10 ++---
 pkgs/top-level/ocaml-packages.nix             |  4 +-
 17 files changed, 113 insertions(+), 64 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/irmin/layers.nix
 create mode 100644 pkgs/development/ocaml-modules/irmin/tezos.nix

diff --git a/pkgs/development/ocaml-modules/irmin/chunk.nix b/pkgs/development/ocaml-modules/irmin/chunk.nix
index 0014bbbcfcb0..9715eb697a17 100644
--- a/pkgs/development/ocaml-modules/irmin/chunk.nix
+++ b/pkgs/development/ocaml-modules/irmin/chunk.nix
@@ -3,10 +3,12 @@
 buildDunePackage rec {
 
   pname = "irmin-chunk";
-  inherit (irmin) version src useDune2;
+  inherit (irmin) version src strictDeps;
 
   propagatedBuildInputs = [ irmin ];
 
+  buildInputs = checkInputs; # dune builds tests at build-time
+
   doCheck = true;
   checkInputs = [ alcotest irmin-test ];
 
diff --git a/pkgs/development/ocaml-modules/irmin/containers.nix b/pkgs/development/ocaml-modules/irmin/containers.nix
index 76383099a41d..669f39696abb 100644
--- a/pkgs/development/ocaml-modules/irmin/containers.nix
+++ b/pkgs/development/ocaml-modules/irmin/containers.nix
@@ -3,10 +3,10 @@
 , alcotest, alcotest-lwt, cacert
 }:
 
-buildDunePackage {
+buildDunePackage rec {
   pname = "irmin-containers";
 
-  inherit (ppx_irmin) src version useDune2;
+  inherit (ppx_irmin) src version strictDeps;
 
   nativeBuildInputs = [
     ppx_irmin
@@ -16,6 +16,9 @@ buildDunePackage {
     irmin irmin-unix irmin-git ppx_irmin lwt mtime
   ];
 
+
+  buildInputs = checkInputs; # dune builds tests at build-time
+
   doCheck = true;
   checkInputs = [
     alcotest alcotest-lwt cacert
diff --git a/pkgs/development/ocaml-modules/irmin/default.nix b/pkgs/development/ocaml-modules/irmin/default.nix
index 447024f6e120..f6ce6429ffb0 100644
--- a/pkgs/development/ocaml-modules/irmin/default.nix
+++ b/pkgs/development/ocaml-modules/irmin/default.nix
@@ -1,14 +1,13 @@
 { lib, buildDunePackage
 , astring, digestif, fmt, jsonm, logs, ocaml_lwt, ocamlgraph, uri
-, repr, ppx_irmin, bheap, uutf
+, repr, ppx_irmin, bheap, uutf, mtime
 }:
 
 buildDunePackage {
   pname = "irmin";
 
-  inherit (ppx_irmin) src version;
+  inherit (ppx_irmin) src version strictDeps;
 
-  useDune2 = true;
   minimumOCamlVersion = "4.08";
 
   propagatedBuildInputs = [
@@ -24,6 +23,7 @@ buildDunePackage {
     bheap
     ppx_irmin
     uutf
+    mtime
   ];
 
   # circular dependency on irmin-mem
diff --git a/pkgs/development/ocaml-modules/irmin/fs.nix b/pkgs/development/ocaml-modules/irmin/fs.nix
index 0e9596751b82..883994616d08 100644
--- a/pkgs/development/ocaml-modules/irmin/fs.nix
+++ b/pkgs/development/ocaml-modules/irmin/fs.nix
@@ -4,12 +4,11 @@ buildDunePackage rec {
 
   pname = "irmin-fs";
 
-  inherit (irmin) version src;
+  inherit (irmin) version src strictDeps;
 
   propagatedBuildInputs = [ irmin ];
 
-  useDune2 = true;
-
+  buildInputs = checkInputs; # dune builds tests at build-time
   checkInputs = lib.optional doCheck irmin-test;
 
   doCheck = true;
diff --git a/pkgs/development/ocaml-modules/irmin/git.nix b/pkgs/development/ocaml-modules/irmin/git.nix
index d477c932928e..4911e23b3d0a 100644
--- a/pkgs/development/ocaml-modules/irmin/git.nix
+++ b/pkgs/development/ocaml-modules/irmin/git.nix
@@ -1,16 +1,14 @@
 { lib, buildDunePackage
-, git, irmin, irmin-test, ppx_irmin, git-cohttp-unix, git-unix
+, git, irmin, irmin-test, ppx_irmin, git-unix
 , digestif, cstruct, fmt, astring, fpath, logs, lwt, uri
 , mtime, alcotest, cacert
 }:
 
-buildDunePackage {
+buildDunePackage rec {
 
   pname = "irmin-git";
 
-  inherit (irmin) version src;
-
-  useDune2 = true;
+  inherit (irmin) version src strictDeps;
 
   propagatedBuildInputs = [
     git
@@ -26,7 +24,8 @@ buildDunePackage {
     uri
   ];
 
-  checkInputs = [ mtime alcotest git-cohttp-unix git-unix irmin-test cacert ];
+  buildInputs = checkInputs; # dune builds tests at build-time
+  checkInputs = [ mtime alcotest git-unix irmin-test cacert ];
 
   doCheck = true;
 
diff --git a/pkgs/development/ocaml-modules/irmin/graphql.nix b/pkgs/development/ocaml-modules/irmin/graphql.nix
index 03c8f1eca291..f49d0490fcaf 100644
--- a/pkgs/development/ocaml-modules/irmin/graphql.nix
+++ b/pkgs/development/ocaml-modules/irmin/graphql.nix
@@ -8,11 +8,12 @@ buildDunePackage rec {
 
   inherit (irmin) version src;
 
-  useDune2 = true;
-
   propagatedBuildInputs = [ cohttp-lwt graphql-cohttp graphql-lwt irmin ];
 
   doCheck = true;
+
+  buildInputs = checkInputs;
+
   checkInputs = [
     alcotest
     alcotest-lwt
diff --git a/pkgs/development/ocaml-modules/irmin/http.nix b/pkgs/development/ocaml-modules/irmin/http.nix
index 7bfae9982021..5413dda28218 100644
--- a/pkgs/development/ocaml-modules/irmin/http.nix
+++ b/pkgs/development/ocaml-modules/irmin/http.nix
@@ -1,5 +1,5 @@
 { lib, buildDunePackage, cohttp-lwt, irmin, webmachine
-, checkseum, git-unix, irmin-git, irmin-test, digestif, git-cohttp-unix
+, checkseum, git-unix, irmin-git, irmin-test, digestif
 , cacert
 }:
 
@@ -7,14 +7,13 @@ buildDunePackage rec {
 
   pname = "irmin-http";
 
-  inherit (irmin) version src;
-
-  useDune2 = true;
+  inherit (irmin) version src strictDeps;
 
   propagatedBuildInputs = [ cohttp-lwt irmin webmachine ];
 
+  buildInputs = checkInputs; # dune builds tests at build-time
   checkInputs = [
-    digestif checkseum git-cohttp-unix git-unix irmin-git irmin-test cacert
+    digestif checkseum git-unix irmin-git irmin-test cacert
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
diff --git a/pkgs/development/ocaml-modules/irmin/mirage-git.nix b/pkgs/development/ocaml-modules/irmin/mirage-git.nix
index e33b766bd4cb..09c1820d6094 100644
--- a/pkgs/development/ocaml-modules/irmin/mirage-git.nix
+++ b/pkgs/development/ocaml-modules/irmin/mirage-git.nix
@@ -6,7 +6,7 @@
 buildDunePackage {
   pname = "irmin-mirage-git";
 
-  inherit (irmin-mirage) version src useDune2;
+  inherit (irmin-mirage) version src strictDeps;
 
   propagatedBuildInputs = [
     irmin-mirage
diff --git a/pkgs/development/ocaml-modules/irmin/mirage-graphql.nix b/pkgs/development/ocaml-modules/irmin/mirage-graphql.nix
index d550b9c924b1..bfbe45b39019 100644
--- a/pkgs/development/ocaml-modules/irmin/mirage-graphql.nix
+++ b/pkgs/development/ocaml-modules/irmin/mirage-graphql.nix
@@ -5,7 +5,7 @@
 buildDunePackage {
   pname = "irmin-mirage-graphql";
 
-  inherit (irmin-mirage) version src useDune2;
+  inherit (irmin-mirage) version src strictDeps;
 
   propagatedBuildInputs = [
     irmin-mirage
diff --git a/pkgs/development/ocaml-modules/irmin/mirage.nix b/pkgs/development/ocaml-modules/irmin/mirage.nix
index 675c8a3fdd28..9e4bd9330799 100644
--- a/pkgs/development/ocaml-modules/irmin/mirage.nix
+++ b/pkgs/development/ocaml-modules/irmin/mirage.nix
@@ -3,7 +3,7 @@
 buildDunePackage {
   pname = "irmin-mirage";
 
-  inherit (irmin) version src useDune2;
+  inherit (irmin) version src strictDeps;
 
   propagatedBuildInputs = [
     irmin fmt ptime mirage-clock
diff --git a/pkgs/development/ocaml-modules/irmin/pack.nix b/pkgs/development/ocaml-modules/irmin/pack.nix
index 12934007cf14..ac707851bb93 100644
--- a/pkgs/development/ocaml-modules/irmin/pack.nix
+++ b/pkgs/development/ocaml-modules/irmin/pack.nix
@@ -1,5 +1,5 @@
 { lib, buildDunePackage
-, alcotest-lwt, index, irmin, irmin-layers, irmin-test, ocaml_lwt, fpath, optint
+, alcotest-lwt, index, irmin, irmin-test, ocaml_lwt, fpath, optint
 }:
 
 buildDunePackage rec {
@@ -7,12 +7,10 @@ buildDunePackage rec {
 
   pname = "irmin-pack";
 
-  inherit (irmin) version src;
-
-  useDune2 = true;
+  inherit (irmin) version src strictDeps;
 
   buildInputs = [ fpath ];
-  propagatedBuildInputs = [ index irmin irmin-layers ocaml_lwt optint ];
+  propagatedBuildInputs = [ index irmin ocaml_lwt optint ];
 
   checkInputs = [ alcotest-lwt irmin-test ];
 
diff --git a/pkgs/development/ocaml-modules/irmin/ppx.nix b/pkgs/development/ocaml-modules/irmin/ppx.nix
index 2eecc3a1e5e6..ae6cab8138c8 100644
--- a/pkgs/development/ocaml-modules/irmin/ppx.nix
+++ b/pkgs/development/ocaml-modules/irmin/ppx.nix
@@ -1,21 +1,22 @@
-{ lib, fetchurl, buildDunePackage, ppxlib, ppx_repr }:
+{ lib, fetchurl, buildDunePackage, ppxlib, ppx_repr, logs }:
 
 buildDunePackage rec {
   pname = "ppx_irmin";
-  version = "2.9.1";
+  version = "3.2.1";
 
   src = fetchurl {
     url = "https://github.com/mirage/irmin/releases/download/${version}/irmin-${version}.tbz";
-    sha256 = "10r7j4z4gx3dp48lavjhpb1cam27n6ch751amslb0drphy53l00n";
+    sha256 = "sha256-nPtykafZDKDlXs4zBArUHnTK3YxkRuBMM1WLwaGVFRg=";
   };
 
   minimumOCamlVersion = "4.08";
 
-  useDune2 = true;
+  strictDeps = true;
 
   propagatedBuildInputs = [
     ppx_repr
     ppxlib
+    logs
   ];
 
   meta = {
diff --git a/pkgs/development/ocaml-modules/irmin/test.nix b/pkgs/development/ocaml-modules/irmin/test.nix
index 90141d925e6f..cbdba13756d6 100644
--- a/pkgs/development/ocaml-modules/irmin/test.nix
+++ b/pkgs/development/ocaml-modules/irmin/test.nix
@@ -1,17 +1,39 @@
 { buildDunePackage
-, alcotest, cmdliner, irmin, metrics-unix, mtime, irmin-layers
+, irmin
+, ppx_irmin
+, alcotest
+, mtime
+, astring
+, fmt
+, jsonm
+, logs
+, lwt
+, metrics-unix
+, ocaml-syntax-shims
+, cmdliner
+, metrics
 }:
 
 buildDunePackage {
 
   pname = "irmin-test";
 
-  inherit (irmin) version src;
-
-  useDune2 = true;
+  inherit (irmin) version src strictDeps;
 
   propagatedBuildInputs = [
-    alcotest cmdliner irmin metrics-unix mtime irmin-layers
+    irmin
+    ppx_irmin
+    alcotest
+    mtime
+    astring
+    fmt
+    jsonm
+    logs
+    lwt
+    metrics-unix
+    ocaml-syntax-shims
+    cmdliner
+    metrics
   ];
 
   meta = irmin.meta // {
diff --git a/pkgs/development/ocaml-modules/irmin/tezos.nix b/pkgs/development/ocaml-modules/irmin/tezos.nix
new file mode 100644
index 000000000000..bd28a3ebe594
--- /dev/null
+++ b/pkgs/development/ocaml-modules/irmin/tezos.nix
@@ -0,0 +1,43 @@
+{ lib, buildDunePackage
+, irmin
+, irmin-pack
+, ppx_irmin
+, digestif
+, cmdliner
+, fmt
+, yojson
+, tezos-base58
+, alcotest
+, hex
+, irmin-test
+, fpath
+}:
+
+buildDunePackage rec {
+  pname = "irmin-tezos";
+
+  inherit (irmin) version src strictDeps;
+
+  propagatedBuildInputs = [
+   irmin
+   irmin-pack
+   ppx_irmin
+   digestif
+   cmdliner
+   fmt
+   yojson
+   tezos-base58
+  ];
+
+  buildInputs = checkInputs; # dune builds tests at build-time
+  checkInputs = [ alcotest hex irmin-test fpath ];
+
+  doCheck = true;
+
+  meta = irmin.meta // {
+    description = "Irmin implementation of the Tezos context hash specification";
+    maintainers = [ lib.maintainers.ulrikstrid ];
+  };
+
+}
+
diff --git a/pkgs/development/ocaml-modules/irmin/unix.nix b/pkgs/development/ocaml-modules/irmin/unix.nix
index 2906e77b1b6f..e84ba383c4e6 100644
--- a/pkgs/development/ocaml-modules/irmin/unix.nix
+++ b/pkgs/development/ocaml-modules/irmin/unix.nix
@@ -1,21 +1,21 @@
 { lib, buildDunePackage
-, checkseum, cmdliner, git-unix, git-cohttp-unix, yaml, fpath
+, checkseum, cmdliner, git-unix, yaml, fpath
 , irmin, irmin-fs, irmin-git, irmin-graphql, irmin-http
-, irmin-pack, irmin-watcher, irmin-test, cacert
+, irmin-pack, irmin-watcher, irmin-test, irmin-tezos, cacert
+, mdx
 }:
 
 buildDunePackage rec {
-
   pname = "irmin-unix";
 
   inherit (irmin) version src;
 
-  useDune2 = true;
+  nativeBuildInputs = [ mdx ];
 
   propagatedBuildInputs = [
     checkseum cmdliner git-unix yaml fpath
     irmin irmin-fs irmin-git irmin-graphql irmin-http
-    irmin-pack irmin-watcher git-cohttp-unix
+    irmin-pack irmin-watcher irmin-tezos
   ];
 
   checkInputs = [
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 859e01e12c00..b3a94a5114b2 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -613,8 +613,6 @@ let
 
     irmin-http = callPackage ../development/ocaml-modules/irmin/http.nix { };
 
-    irmin-layers = callPackage ../development/ocaml-modules/irmin/layers.nix { };
-
     irmin-mirage = callPackage ../development/ocaml-modules/irmin/mirage.nix { };
 
     irmin-mirage-git = callPackage ../development/ocaml-modules/irmin/mirage-git.nix { };
@@ -625,6 +623,8 @@ let
 
     irmin-test = callPackage ../development/ocaml-modules/irmin/test.nix { };
 
+    irmin-tezos = callPackage ../development/ocaml-modules/irmin/tezos.nix { };
+
     irmin-unix = callPackage ../development/ocaml-modules/irmin/unix.nix { };
 
     irmin-watcher = callPackage ../development/ocaml-modules/irmin-watcher { };
