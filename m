From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_ocamlPackages.conduit*:_2.2.2_=E2=86=92_3.0.0?=
Date: Mon, 16 Nov 2020 11:04:48 +0000
Message-ID: <103961.patch.3f90932a651d@nixpkgs.nixlore.dev>
In-Reply-To: <103961@nixpkgs.nixlore.dev>
References: <103961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103961/commits/3f90932a651dc10f5e66f3d5d1cd8b6b64209626
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/conduit/async-ssl.nix       | 15 ++++++++++++++
 .../ocaml-modules/conduit/async-tls.nix       | 15 ++++++++++++++
 .../ocaml-modules/conduit/async.nix           | 15 ++++++++------
 .../ocaml-modules/conduit/default.nix         | 19 +++++++++++-------
 .../ocaml-modules/conduit/lwt-ssl.nix         | 13 ++++++++++++
 .../ocaml-modules/conduit/lwt-tls.nix         | 15 ++++++++++++++
 .../ocaml-modules/conduit/lwt-unix.nix        | 20 -------------------
 .../development/ocaml-modules/conduit/lwt.nix | 12 +++++++----
 .../ocaml-modules/conduit/mirage.nix          | 16 +++++++++++++++
 .../development/ocaml-modules/conduit/tls.nix | 15 ++++++++++++++
 pkgs/top-level/ocaml-packages.nix             | 10 +++++++++-
 11 files changed, 127 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/development/ocaml-modules/conduit/async-ssl.nix
 create mode 100644 pkgs/development/ocaml-modules/conduit/async-tls.nix
 create mode 100644 pkgs/development/ocaml-modules/conduit/lwt-ssl.nix
 create mode 100644 pkgs/development/ocaml-modules/conduit/lwt-tls.nix
 delete mode 100644 pkgs/development/ocaml-modules/conduit/lwt-unix.nix
 create mode 100644 pkgs/development/ocaml-modules/conduit/mirage.nix
 create mode 100644 pkgs/development/ocaml-modules/conduit/tls.nix

diff --git a/pkgs/development/ocaml-modules/conduit/async-ssl.nix b/pkgs/development/ocaml-modules/conduit/async-ssl.nix
new file mode 100644
index 000000000000..ade6ea5f8334
--- /dev/null
+++ b/pkgs/development/ocaml-modules/conduit/async-ssl.nix
@@ -0,0 +1,15 @@
+{ buildDunePackage, conduit
+, conduit-async, async, async_ssl, core
+}:
+
+buildDunePackage {
+  pname = "conduit-async-ssl";
+
+  inherit (conduit) src version useDune2 minimumOCamlVersion;
+
+  propagatedBuildInputs = [ conduit-async async async_ssl core ];
+
+  meta = conduit.meta // {
+    description = "A portable network connection establishment library using Async and OpenSSL";
+  };
+}
diff --git a/pkgs/development/ocaml-modules/conduit/async-tls.nix b/pkgs/development/ocaml-modules/conduit/async-tls.nix
new file mode 100644
index 000000000000..6126c4c73706
--- /dev/null
+++ b/pkgs/development/ocaml-modules/conduit/async-tls.nix
@@ -0,0 +1,15 @@
+{ buildDunePackage, conduit
+, conduit-async, conduit-tls, async, core
+}:
+
+buildDunePackage {
+  pname = "conduit-async-tls";
+
+  inherit (conduit) src version useDune2 minimumOCamlVersion;
+
+  propagatedBuildInputs = [ conduit-async conduit-tls async core ];
+
+  meta = conduit.meta // {
+    description = "A portable network connection establishment library using Async and ocaml-tls";
+  };
+}
diff --git a/pkgs/development/ocaml-modules/conduit/async.nix b/pkgs/development/ocaml-modules/conduit/async.nix
index f16819ed8aef..bb3050a8cc0b 100644
--- a/pkgs/development/ocaml-modules/conduit/async.nix
+++ b/pkgs/development/ocaml-modules/conduit/async.nix
@@ -1,17 +1,20 @@
-{ stdenv, buildDunePackage, async, async_ssl, ppx_sexp_conv, conduit }:
+{ lib, buildDunePackage
+, async, core, conduit, cstruct
+, ke, fmt, bigstringaf, rresult
+}:
 
-if !stdenv.lib.versionAtLeast conduit.version "1.0"
+if !lib.versionAtLeast conduit.version "1.0"
 then conduit
 else
 
 buildDunePackage {
 	pname = "conduit-async";
-	useDune2 = true;
-	inherit (conduit) version src;
+	inherit (conduit) version src useDune2;
 
-	buildInputs = [ ppx_sexp_conv ];
+	propagatedBuildInputs = [ core async conduit cstruct ];
 
-	propagatedBuildInputs = [ async async_ssl conduit ];
+	doCheck = true;
+	checkInputs = [ ke fmt bigstringaf rresult ];
 
 	meta = conduit.meta // {
 		description = "A network connection establishment library for Async";
diff --git a/pkgs/development/ocaml-modules/conduit/default.nix b/pkgs/development/ocaml-modules/conduit/default.nix
index 27b2a329b26e..7a4029824e20 100644
--- a/pkgs/development/ocaml-modules/conduit/default.nix
+++ b/pkgs/development/ocaml-modules/conduit/default.nix
@@ -1,21 +1,26 @@
 { stdenv, fetchurl, buildDunePackage
-, ppx_sexp_conv, sexplib, astring, uri, logs
-, ipaddr, ipaddr-sexp
+, stdlib-shims, ipaddr, domain-name
+, rresult, alcotest
 }:
 
 buildDunePackage rec {
   pname = "conduit";
-  version = "2.2.2";
+  version = "3.0.0";
 
   minimumOCamlVersion = "4.07";
 
+  useDune2 = true;
+
   src = fetchurl {
-    url = "https://github.com/mirage/ocaml-conduit/releases/download/v2.2.2/conduit-v2.2.2.tbz";
-    sha256 = "1zb83w2pq9c8xrappfxa6y5q93772f5dj22x78camsm77a2c2z55";
+    url = "https://github.com/mirage/ocaml-conduit/releases/download/v${version}/conduit-v${version}.tbz";
+    sha256 = "1fyd6d00arf8pisddia7sk6jlhdrp0d37lh9zjsj5ip892812l4b";
   };
 
-  buildInputs = [ ppx_sexp_conv ];
-  propagatedBuildInputs = [ astring ipaddr ipaddr-sexp sexplib uri ];
+  buildInputs = [ stdlib-shims ];
+  propagatedBuildInputs = [ ipaddr domain-name ];
+
+  doCheck = true;
+  checkInputs = [ rresult alcotest ];
 
   meta = {
     description = "A network connection establishment library";
diff --git a/pkgs/development/ocaml-modules/conduit/lwt-ssl.nix b/pkgs/development/ocaml-modules/conduit/lwt-ssl.nix
new file mode 100644
index 000000000000..ee211bd7c281
--- /dev/null
+++ b/pkgs/development/ocaml-modules/conduit/lwt-ssl.nix
@@ -0,0 +1,13 @@
+{ buildDunePackage, conduit, conduit-lwt, lwt_ssl }:
+
+buildDunePackage {
+  pname = "conduit-lwt-ssl";
+
+  inherit (conduit) src version useDune2 minimumOCamlVersion;
+
+  propagatedBuildInputs = [ conduit-lwt lwt_ssl ];
+
+  meta = conduit.meta // {
+    description = "A portable network connection establishment library using Lwt and OpenSSL";
+  };
+}
diff --git a/pkgs/development/ocaml-modules/conduit/lwt-tls.nix b/pkgs/development/ocaml-modules/conduit/lwt-tls.nix
new file mode 100644
index 000000000000..f7c7a4dbe783
--- /dev/null
+++ b/pkgs/development/ocaml-modules/conduit/lwt-tls.nix
@@ -0,0 +1,15 @@
+{ buildDunePackage, conduit
+, conduit-lwt, conduit-tls, mirage-crypto-rng
+}:
+
+buildDunePackage {
+  pname = "conduit-lwt-tls";
+
+  inherit (conduit) src version useDune2 minimumOCamlVersion;
+
+  propagatedBuildInputs = [ conduit-lwt conduit-tls mirage-crypto-rng ];
+
+  meta = conduit.meta // {
+    description = "A portable network connection establishment library using Lwt and ocaml-tls";
+  };
+}
diff --git a/pkgs/development/ocaml-modules/conduit/lwt-unix.nix b/pkgs/development/ocaml-modules/conduit/lwt-unix.nix
deleted file mode 100644
index b3c7e7fa86f9..000000000000
--- a/pkgs/development/ocaml-modules/conduit/lwt-unix.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-{ stdenv, buildDunePackage
-, conduit-lwt, ppx_sexp_conv, ocaml_lwt, uri, ipaddr, ipaddr-sexp
-, lwt_ssl, tls
-}:
-
-buildDunePackage {
-	pname = "conduit-lwt-unix";
-	inherit (conduit-lwt) version src minimumOCamlVersion;
-
-	useDune2 = true;
-
-	buildInputs = [ ppx_sexp_conv ];
-
-	propagatedBuildInputs =
-		[ conduit-lwt ocaml_lwt uri ipaddr ipaddr-sexp tls lwt_ssl ];
-
-	meta = conduit-lwt.meta // {
-		description = "A network connection establishment library for Lwt_unix";
-	};
-}
diff --git a/pkgs/development/ocaml-modules/conduit/lwt.nix b/pkgs/development/ocaml-modules/conduit/lwt.nix
index 9bcd98e06a49..31102bafad3b 100644
--- a/pkgs/development/ocaml-modules/conduit/lwt.nix
+++ b/pkgs/development/ocaml-modules/conduit/lwt.nix
@@ -1,12 +1,16 @@
-{ stdenv, buildDunePackage, ppx_sexp_conv, conduit, ocaml_lwt, sexplib }:
+{ buildDunePackage
+, conduit, ocaml_lwt, cstruct
+, ke, fmt, rresult, bigstringaf
+}:
 
 buildDunePackage {
 	pname = "conduit-lwt";
-	inherit (conduit) version src minimumOCamlVersion;
+	inherit (conduit) version src minimumOCamlVersion useDune2;
 
-	buildInputs = [ ppx_sexp_conv ];
+	propagatedBuildInputs = [ conduit cstruct ocaml_lwt ];
 
-	propagatedBuildInputs = [ conduit ocaml_lwt sexplib ];
+	doCheck = true;
+	checkInputs = [ ke fmt rresult bigstringaf ];
 
 	meta = conduit.meta // {
 		description = "A network connection establishment library for Lwt";
diff --git a/pkgs/development/ocaml-modules/conduit/mirage.nix b/pkgs/development/ocaml-modules/conduit/mirage.nix
new file mode 100644
index 000000000000..1d8863a14f01
--- /dev/null
+++ b/pkgs/development/ocaml-modules/conduit/mirage.nix
@@ -0,0 +1,16 @@
+{ buildDunePackage, conduit
+}:
+
+buildDunePackage {
+  pname = "conduit-mirage";
+
+  inherit (conduit) src version useDune2 minimumOCamlVersion;
+
+  propagatedBuildInputs = [
+    ke tcpip mirage-flow mirage-time dns-client ke bigstringaf
+  ];
+
+  meta = conduit.meta // {
+    description = "A network connection establishment library for MirageOS";
+  };
+}
diff --git a/pkgs/development/ocaml-modules/conduit/tls.nix b/pkgs/development/ocaml-modules/conduit/tls.nix
new file mode 100644
index 000000000000..b15aefb3adb7
--- /dev/null
+++ b/pkgs/development/ocaml-modules/conduit/tls.nix
@@ -0,0 +1,15 @@
+{ buildDunePackage, conduit
+, ke, tls, logs, bigstringaf
+}:
+
+buildDunePackage {
+  pname = "conduit-tls";
+
+  inherit (conduit) src version useDune2 minimumOCamlVersion;
+
+  propagatedBuildInputs = [ conduit ke tls logs bigstringaf ];
+
+  meta = conduit.meta // {
+    description = "A network connection establishment library with TLS/SSL support";
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 9cc95dd4f56b..1dffe6a00b4a 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -143,9 +143,17 @@ let
 
     conduit-async = callPackage ../development/ocaml-modules/conduit/async.nix { };
 
+    conduit-async-ssl = callPackage ../development/ocaml-modules/conduit/async-ssl.nix { };
+
+    conduit-async-tls = callPackage ../development/ocaml-modules/conduit/async-tls.nix { };
+
     conduit-lwt = callPackage ../development/ocaml-modules/conduit/lwt.nix { };
 
-    conduit-lwt-unix = callPackage ../development/ocaml-modules/conduit/lwt-unix.nix { };
+    conduit-lwt-ssl = callPackage ../development/ocaml-modules/conduit/lwt-ssl.nix { };
+
+    conduit-lwt-tls = callPackage ../development/ocaml-modules/conduit/lwt-tls.nix { };
+
+    conduit-tls = callPackage ../development/ocaml-modules/conduit/tls.nix { };
 
     config-file = callPackage ../development/ocaml-modules/config-file { };
 
