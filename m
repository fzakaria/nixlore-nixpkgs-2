From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/46] ocamlPackages.cohttp: 4.0.0 -> 5.0.0
Date: Thu, 24 Mar 2022 17:37:05 +0000
Message-ID: <165661.patch.3542f30cf5a8@nixpkgs.nixlore.dev>
In-Reply-To: <165661@nixpkgs.nixlore.dev>
References: <165661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165661/commits/3542f30cf5a84182ff2ab58036301d490119deae
X-GitHub-Login: StridBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/cohttp/async.nix |  2 ++
 .../ocaml-modules/cohttp/default.nix            | 12 ++++++------
 .../ocaml-modules/ocsigen-server/cohttp_5.patch | 17 +++++++++++++++++
 .../ocaml-modules/ocsigen-server/default.nix    |  2 ++
 4 files changed, 27 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/ocaml-modules/ocsigen-server/cohttp_5.patch

diff --git a/pkgs/development/ocaml-modules/cohttp/async.nix b/pkgs/development/ocaml-modules/cohttp/async.nix
index 060d2c6fb6a8..bc0c44cd38e5 100644
--- a/pkgs/development/ocaml-modules/cohttp/async.nix
+++ b/pkgs/development/ocaml-modules/cohttp/async.nix
@@ -17,6 +17,7 @@
 , ounit
 , mirage-crypto
 , core
+, core_unix
 }:
 
 buildDunePackage {
@@ -45,6 +46,7 @@ buildDunePackage {
     uri
     uri-sexp
     ipaddr
+    core_unix
   ];
 
   doCheck = true;
diff --git a/pkgs/development/ocaml-modules/cohttp/default.nix b/pkgs/development/ocaml-modules/cohttp/default.nix
index c1dc973d0eea..fb34fe17cc6d 100644
--- a/pkgs/development/ocaml-modules/cohttp/default.nix
+++ b/pkgs/development/ocaml-modules/cohttp/default.nix
@@ -1,27 +1,27 @@
 { lib, fetchurl, buildDunePackage
 , ppx_sexp_conv, base64, jsonm, re, stringext, uri-sexp
-, ocaml, fmt, alcotest
+, ocaml, fmt, alcotest, uri, sexplib0, crowbar
 }:
 
 buildDunePackage rec {
   pname = "cohttp";
-  version = "4.0.0";
+  version = "5.0.0";
 
   useDune2 = true;
 
   minimumOCamlVersion = "4.08";
 
   src = fetchurl {
-    url = "https://github.com/mirage/ocaml-cohttp/releases/download/v${version}/cohttp-v${version}.tbz";
-    sha256 = "bd7aa4cd2c82744990ed7c49e3ee7a40324c64cb3d8509804809155e2bacd1d2";
+    url = "https://github.com/mirage/ocaml-cohttp/releases/download/v${version}/cohttp-${version}.tbz";
+    sha256 = "sha256-/W/0uGyBg1XWGzoIYoWW2/UX1qfabo7exIG7BlPKWgU=";
   };
 
   buildInputs = [ jsonm ppx_sexp_conv ];
 
-  propagatedBuildInputs = [ base64 re stringext uri-sexp ];
+  propagatedBuildInputs = [ base64 re stringext uri-sexp uri sexplib0 ];
 
   doCheck = lib.versionAtLeast ocaml.version "4.05";
-  checkInputs = [ fmt alcotest ];
+  checkInputs = [ fmt alcotest crowbar ];
 
   meta = {
     description = "HTTP(S) library for Lwt, Async and Mirage";
diff --git a/pkgs/development/ocaml-modules/ocsigen-server/cohttp_5.patch b/pkgs/development/ocaml-modules/ocsigen-server/cohttp_5.patch
new file mode 100644
index 000000000000..a4f005bd996d
--- /dev/null
+++ b/pkgs/development/ocaml-modules/ocsigen-server/cohttp_5.patch
@@ -0,0 +1,17 @@
+diff --git a/src/server/ocsigen_cohttp.ml b/src/server/ocsigen_cohttp.ml
+index 4363cff7..b363f042 100644
+--- a/src/server/ocsigen_cohttp.ml
++++ b/src/server/ocsigen_cohttp.ml
+@@ -28,11 +28,7 @@ let _print_request fmt request =
+     Cohttp.(Code.string_of_method (Request.meth request));
+ 
+   Cohttp.Header.iter
+-    (fun key values ->
+-       (print_list
+-          (fun fmt value -> Format.fprintf fmt "\t%s = %s\n" key value)
+-          fmt
+-          values))
++    (fun key value -> Format.fprintf fmt "\t%s = %s\n" key value)
+     (Cohttp.Request.headers request)
+ 
+ let connections = Hashtbl.create 256
diff --git a/pkgs/development/ocaml-modules/ocsigen-server/default.nix b/pkgs/development/ocaml-modules/ocsigen-server/default.nix
index 704354202d10..770d3126e1d5 100644
--- a/pkgs/development/ocaml-modules/ocsigen-server/default.nix
+++ b/pkgs/development/ocaml-modules/ocsigen-server/default.nix
@@ -30,6 +30,8 @@ buildDunePackage rec {
     sha256 = "sha256:1vzza33hd41740dqrx4854rqpyd8wv7kwpsvvmlpck841i9lh8h5";
   };
 
+  patches = [ ./cohttp_5.patch ];
+
   nativeBuildInputs = [ makeWrapper which ];
   buildInputs = [ lwt_react camlzip ];
 
