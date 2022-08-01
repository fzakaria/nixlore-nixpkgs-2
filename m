From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/68] Attempted update ocamlPackages.dns to 6.2.2
Date: Mon, 01 Aug 2022 01:26:02 +0000
Message-ID: <184394.patch.02601880e3f1@nixpkgs.nixlore.dev>
In-Reply-To: <184394@nixpkgs.nixlore.dev>
References: <184394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184394/commits/02601880e3f191de99350e7b57093ae0dda24e60
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/dns/bos.nix    | 29 +++++++++++++
 .../development/ocaml-modules/dns/certify.nix |  6 +--
 pkgs/development/ocaml-modules/dns/cli.nix    | 18 ++++----
 pkgs/development/ocaml-modules/dns/client.nix | 16 +++----
 .../development/ocaml-modules/dns/default.nix |  8 ++--
 pkgs/development/ocaml-modules/dns/fmt.nix    | 31 ++++++++++++++
 pkgs/development/ocaml-modules/dns/logs.nix   | 42 +++++++++++++++++++
 pkgs/development/ocaml-modules/dns/sec.nix    | 34 +++++++++++++++
 .../ocaml-modules/domain-name/default.nix     |  6 +--
 pkgs/top-level/ocaml-packages.nix             |  2 +
 10 files changed, 166 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/development/ocaml-modules/dns/bos.nix
 create mode 100644 pkgs/development/ocaml-modules/dns/fmt.nix
 create mode 100644 pkgs/development/ocaml-modules/dns/logs.nix
 create mode 100644 pkgs/development/ocaml-modules/dns/sec.nix

diff --git a/pkgs/development/ocaml-modules/dns/bos.nix b/pkgs/development/ocaml-modules/dns/bos.nix
new file mode 100644
index 000000000000..7265577212be
--- /dev/null
+++ b/pkgs/development/ocaml-modules/dns/bos.nix
@@ -0,0 +1,29 @@
+{ stdenv, lib, fetchurl, ocaml, findlib, ocamlbuild, topkg
+, astring, fmt, fpath, rresult, callPackage
+}:
+
+stdenv.mkDerivation rec {
+  pname = "ocaml${ocaml.version}-bos";
+  version = "0.2.1";
+
+  src = fetchurl {
+    url = "https://erratique.ch/software/bos/releases/bos-${version}.tbz";
+    sha256 = "sha256-2NYueGsQ1pfgRXIFqO7eqifrzJDxhV8Y3xkMrC49jzc=";
+  };
+
+  nativeBuildInputs = [ ocaml findlib ocamlbuild topkg ];
+  buildInputs = [ topkg ];
+  propagatedBuildInputs = [ astring fmt fpath (callPackage ./logs.nix {}) rresult ];
+
+  strictDeps = true;
+
+  inherit (topkg) buildPhase installPhase;
+
+  meta = {
+    description = "Basic OS interaction for OCaml";
+    homepage = "https://erratique.ch/software/bos";
+    license = lib.licenses.isc;
+    maintainers = [ lib.maintainers.vbgl ];
+    inherit (ocaml.meta) platforms;
+  };
+}
diff --git a/pkgs/development/ocaml-modules/dns/certify.nix b/pkgs/development/ocaml-modules/dns/certify.nix
index ff98b5508617..3df90df3445a 100644
--- a/pkgs/development/ocaml-modules/dns/certify.nix
+++ b/pkgs/development/ocaml-modules/dns/certify.nix
@@ -1,7 +1,7 @@
 { buildDunePackage, dns, dns-tsig, dns-mirage, randomconv, x509
 , mirage-random, mirage-time, mirage-clock
-, logs, mirage-crypto-pk, mirage-crypto-rng, mirage-crypto-ec, lwt
-, tcpip
+, mirage-crypto-pk, mirage-crypto-rng, mirage-crypto-ec, lwt
+, tcpip, callPackage
 }:
 
 buildDunePackage {
@@ -18,7 +18,7 @@ buildDunePackage {
     mirage-random
     mirage-time
     mirage-clock
-    logs
+    (callPackage ./logs.nix {  })
     mirage-crypto-pk
     mirage-crypto-rng
     mirage-crypto-ec
diff --git a/pkgs/development/ocaml-modules/dns/cli.nix b/pkgs/development/ocaml-modules/dns/cli.nix
index f20f1373633a..45194d25b5cd 100644
--- a/pkgs/development/ocaml-modules/dns/cli.nix
+++ b/pkgs/development/ocaml-modules/dns/cli.nix
@@ -1,7 +1,7 @@
-{ buildDunePackage, dns, dns-tsig, dns-client, dns-server, dns-certify
-, bos, cmdliner, fpath, x509, mirage-crypto, mirage-crypto-pk
-, mirage-crypto-rng, hex, ptime, mtime, logs, fmt, ipaddr, lwt
-, randomconv, alcotest
+{ buildDunePackage, dns, dns-tsig, dns-client, dns-server, dns-certify, dnssec
+, cmdliner_1_1, fpath, x509, mirage-crypto, mirage-crypto-pk
+, mirage-crypto-rng, hex, ptime, mtime, ipaddr, lwt
+, randomconv, alcotest, callPackage
 }:
 
 buildDunePackage {
@@ -15,12 +15,14 @@ buildDunePackage {
   # an executable package
   buildInputs = [
     dns
+    dnssec
     dns-tsig
     dns-client
     dns-server
     dns-certify
-    bos
-    cmdliner
+    # using call package as outlined in https://nixos.wiki/wiki/Nixpkgs/Modifying_Packages
+    (callPackage ./bos.nix {} )
+    cmdliner_1_1
     fpath
     x509
     mirage-crypto
@@ -29,8 +31,8 @@ buildDunePackage {
     hex
     ptime
     mtime
-    logs
-    fmt
+    (callPackage ./logs.nix {})
+    (callPackage ./fmt.nix {})
     ipaddr
     lwt
     randomconv
diff --git a/pkgs/development/ocaml-modules/dns/client.nix b/pkgs/development/ocaml-modules/dns/client.nix
index 6ef93dc4ad1d..4d77869825db 100644
--- a/pkgs/development/ocaml-modules/dns/client.nix
+++ b/pkgs/development/ocaml-modules/dns/client.nix
@@ -1,6 +1,6 @@
-{ lib, buildDunePackage, dns, lwt, mirage-clock, mirage-time
+{ lib, buildDunePackage, dns, lwt, mirage-clock, mirage-time, callPackage
 , mirage-random, mirage-crypto-rng, mtime, randomconv
-, cstruct, fmt, logs, rresult, domain-name, ipaddr, alcotest
+, cstruct, rresult, domain-name, ipaddr, alcotest
 , ca-certs, ca-certs-nss
 , happy-eyeballs
 , tcpip
@@ -11,12 +11,12 @@ buildDunePackage {
   pname = "dns-client";
   inherit (dns) src version;
 
-  propagatedBuildInputs = [ cstruct fmt logs dns randomconv domain-name ipaddr
-                            lwt mirage-random mirage-time mirage-clock
-                            ca-certs ca-certs-nss happy-eyeballs tcpip tls tls-mirage
-                            mtime mirage-crypto-rng ];
-  checkInputs = [ alcotest ];
-  doCheck = true;
+  propagatedBuildInputs = [ cstruct (callPackage ./fmt.nix { } ) (callPackage
+                            ./logs.nix {}) dns randomconv domain-name ipaddr lwt
+                            mirage-random mirage-time mirage-clock ca-certs
+                            ca-certs-nss happy-eyeballs tcpip tls tls-mirage
+                            mtime mirage-crypto-rng ]; checkInputs = [ alcotest
+                            ]; doCheck = true;
 
   meta = dns.meta // {
     description = "Pure DNS resolver API";
diff --git a/pkgs/development/ocaml-modules/dns/default.nix b/pkgs/development/ocaml-modules/dns/default.nix
index 2829b8a42fab..273c2a18deda 100644
--- a/pkgs/development/ocaml-modules/dns/default.nix
+++ b/pkgs/development/ocaml-modules/dns/default.nix
@@ -1,19 +1,19 @@
 { lib, buildDunePackage, fetchurl, alcotest
-, cstruct, domain-name, duration, gmap, ipaddr, logs, lru, metrics, ptime, fmt
+, cstruct, domain-name, duration, gmap, ipaddr, lru, metrics, ptime, base64, callPackage
 }:
 
 buildDunePackage rec {
   pname = "dns";
-  version = "6.1.4";
+  version = "6.2.2";
 
   minimalOCamlVersion = "4.08";
 
   src = fetchurl {
     url = "https://github.com/mirage/ocaml-dns/releases/download/v${version}/dns-${version}.tbz";
-    sha256 = "sha256-nO9hRFOQzm3j57S1xTUC/j8ejSB+aDcsw/pOi893kHY=";
+    sha256 = "sha256-U4QkRq+suFJRoaRkP6dOGFZx0Pjq87wAgOhfOqzJwn8=";
   };
 
-  propagatedBuildInputs = [ fmt logs ptime domain-name gmap cstruct ipaddr lru duration metrics ];
+  propagatedBuildInputs = [ (callPackage ./fmt.nix {}) (callPackage ./logs.nix {}) ptime domain-name gmap cstruct ipaddr lru duration metrics base64 ];
 
   doCheck = true;
   checkInputs = [ alcotest ];
diff --git a/pkgs/development/ocaml-modules/dns/fmt.nix b/pkgs/development/ocaml-modules/dns/fmt.nix
new file mode 100644
index 000000000000..b102a2231a95
--- /dev/null
+++ b/pkgs/development/ocaml-modules/dns/fmt.nix
@@ -0,0 +1,31 @@
+{ lib, stdenv, fetchurl, ocaml, findlib, ocamlbuild, topkg, cmdliner_1_1, seq, stdlib-shims }:
+
+if lib.versionOlder ocaml.version "4.05"
+then throw "fmt is not available for OCaml ${ocaml.version}"
+else
+
+stdenv.mkDerivation rec {
+  version = "0.8.9";
+  pname = "ocaml${ocaml.version}-fmt";
+
+  src = fetchurl {
+    url = "https://erratique.ch/software/fmt/releases/fmt-${version}.tbz";
+    sha256 = "0gkkkj4x678vxdda4xaw2dd44qjacavsvn5nx8gydfwah6pjbkxk";
+  };
+
+  nativeBuildInputs = [ ocaml findlib ocamlbuild topkg ];
+  buildInputs = [ cmdliner_1_1 topkg ];
+  propagatedBuildInputs = [ seq stdlib-shims ];
+
+  strictDeps = true;
+
+  inherit (topkg) buildPhase installPhase;
+
+  meta = with lib; {
+    homepage = "https://erratique.ch/software/fmt";
+    license = licenses.isc;
+    description = "OCaml Format pretty-printer combinators";
+    inherit (ocaml.meta) platforms;
+    maintainers = [ maintainers.vbgl ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/dns/logs.nix b/pkgs/development/ocaml-modules/dns/logs.nix
new file mode 100644
index 000000000000..1d4ac3605aea
--- /dev/null
+++ b/pkgs/development/ocaml-modules/dns/logs.nix
@@ -0,0 +1,42 @@
+{ lib, stdenv, fetchurl, ocaml, findlib, ocamlbuild
+, topkg, result, lwt, cmdliner_1_1, callPackage
+, js_of_ocaml
+, jsooSupport ? true
+}:
+let
+  pname = "logs";
+  webpage = "https://erratique.ch/software/${pname}";
+in
+
+if lib.versionOlder ocaml.version "4.03"
+then throw "logs is not available for OCaml ${ocaml.version}"
+else
+
+stdenv.mkDerivation rec {
+  name = "ocaml${ocaml.version}-${pname}-${version}";
+  version = "0.7.0";
+
+  src = fetchurl {
+    url = "${webpage}/releases/${pname}-${version}.tbz";
+    sha256 = "1jnmd675wmsmdwyb5mx5b0ac66g4c6gpv5s4mrx2j6pb0wla1x46";
+  };
+
+  nativeBuildInputs = [ ocaml findlib ocamlbuild topkg ];
+  buildInputs = [ (callPackage ./fmt.nix {} ) cmdliner_1_1 lwt topkg ]
+    ++ lib.optional jsooSupport js_of_ocaml;
+  propagatedBuildInputs = [ result ];
+
+  strictDeps = true;
+
+  buildPhase = "${topkg.run} build --with-js_of_ocaml ${lib.boolToString jsooSupport}";
+
+  inherit (topkg) installPhase;
+
+  meta = with lib; {
+    description = "Logging infrastructure for OCaml";
+    homepage = webpage;
+    inherit (ocaml.meta) platforms;
+    maintainers = [ maintainers.sternenseemann ];
+    license = licenses.isc;
+  };
+}
diff --git a/pkgs/development/ocaml-modules/dns/sec.nix b/pkgs/development/ocaml-modules/dns/sec.nix
new file mode 100644
index 000000000000..c83a2bd25cfe
--- /dev/null
+++ b/pkgs/development/ocaml-modules/dns/sec.nix
@@ -0,0 +1,34 @@
+{ buildDunePackage, dns, dns-server, dns-mirage, lru, duration, base64, cstruct
+, randomconv, lwt, mirage-crypto, mirage-crypto-pk, mirage-crypto-ec
+, tcpip, tls, tls-mirage, domain-name
+, alcotest, callPackage
+}:
+
+buildDunePackage {
+  pname = "dnssec";
+
+  inherit (dns) version src;
+
+  propagatedBuildInputs = [
+    cstruct
+    mirage-crypto
+    mirage-crypto-pk
+    mirage-crypto-ec
+    (callPackage ./logs.nix {} )
+    dns
+    domain-name
+  ];
+
+  doCheck = true;
+  checkInputs = [
+    alcotest
+    dns
+    mirage-crypto-pk
+    base64
+    (callPackage ./logs.nix {} )
+  ];
+
+  meta = dns.meta // {
+    description = "DNSSec (DNS security extensions) for OCaml-DNS, including signing and verifying of RRSIG records.";
+  };
+}
diff --git a/pkgs/development/ocaml-modules/domain-name/default.nix b/pkgs/development/ocaml-modules/domain-name/default.nix
index a34c06aa8ee1..3a77796ef25b 100644
--- a/pkgs/development/ocaml-modules/domain-name/default.nix
+++ b/pkgs/development/ocaml-modules/domain-name/default.nix
@@ -5,13 +5,13 @@
 
 buildDunePackage rec {
   pname = "domain-name";
-  version = "0.3.0";
+  version = "0.4.0";
 
   useDune2 = true;
 
   src = fetchurl {
-    url = "https://github.com/hannesm/domain-name/releases/download/v${version}/domain-name-v${version}.tbz";
-    sha256 = "12kc9p2a2fi1ipc2hyhbzivxpph3npglxwdgvhd6v20rqqdyvnad";
+    url = "https://github.com/hannesm/domain-name/releases/download/v${version}/domain-name-${version}.tbz";
+    sha256 = "sha256-pcBuIoRYlSAZc+gS/jAZJ00duBwKeHPabIAHxK0hCMU=";
   };
 
   minimumOCamlVersion = "4.03";
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 1955f962b7c7..da6cb69b8221 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -308,6 +308,8 @@ let
 
     dns-tsig = callPackage ../development/ocaml-modules/dns/tsig.nix { };
 
+    dnssec = callPackage ../development/ocaml-modules/dns/sec.nix { };
+
     dolmen =  callPackage ../development/ocaml-modules/dolmen { };
 
     dolog = callPackage ../development/ocaml-modules/dolog { };
