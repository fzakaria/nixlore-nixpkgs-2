From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/68] ocamlPackages.dns: 6.1.4 -> 6.2.2
Date: Mon, 01 Aug 2022 01:26:05 +0000
Message-ID: <184394.patch.c71d88c41174@nixpkgs.nixlore.dev>
In-Reply-To: <184394@nixpkgs.nixlore.dev>
References: <184394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184394/commits/c71d88c41174a9b5622ea49a251fbcbf0436e150
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/dns/bos.nix    | 29 -------------
 .../development/ocaml-modules/dns/certify.nix |  6 +--
 pkgs/development/ocaml-modules/dns/cli.nix    | 14 +++----
 pkgs/development/ocaml-modules/dns/client.nix | 31 ++++++++++----
 .../development/ocaml-modules/dns/default.nix | 17 +++++++-
 pkgs/development/ocaml-modules/dns/fmt.nix    | 31 --------------
 pkgs/development/ocaml-modules/dns/logs.nix   | 42 -------------------
 .../ocaml-modules/dns/resolver.nix            |  3 +-
 pkgs/development/ocaml-modules/dns/sec.nix    | 10 +++--
 pkgs/development/ocaml-modules/dns/stub.nix   |  3 +-
 .../ocaml-modules/emile/default.nix           |  4 +-
 pkgs/top-level/ocaml-packages.nix             | 20 +++++----
 12 files changed, 72 insertions(+), 138 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/dns/bos.nix
 delete mode 100644 pkgs/development/ocaml-modules/dns/fmt.nix
 delete mode 100644 pkgs/development/ocaml-modules/dns/logs.nix

diff --git a/pkgs/development/ocaml-modules/dns/bos.nix b/pkgs/development/ocaml-modules/dns/bos.nix
deleted file mode 100644
index 7265577212be..000000000000
--- a/pkgs/development/ocaml-modules/dns/bos.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ stdenv, lib, fetchurl, ocaml, findlib, ocamlbuild, topkg
-, astring, fmt, fpath, rresult, callPackage
-}:
-
-stdenv.mkDerivation rec {
-  pname = "ocaml${ocaml.version}-bos";
-  version = "0.2.1";
-
-  src = fetchurl {
-    url = "https://erratique.ch/software/bos/releases/bos-${version}.tbz";
-    sha256 = "sha256-2NYueGsQ1pfgRXIFqO7eqifrzJDxhV8Y3xkMrC49jzc=";
-  };
-
-  nativeBuildInputs = [ ocaml findlib ocamlbuild topkg ];
-  buildInputs = [ topkg ];
-  propagatedBuildInputs = [ astring fmt fpath (callPackage ./logs.nix {}) rresult ];
-
-  strictDeps = true;
-
-  inherit (topkg) buildPhase installPhase;
-
-  meta = {
-    description = "Basic OS interaction for OCaml";
-    homepage = "https://erratique.ch/software/bos";
-    license = lib.licenses.isc;
-    maintainers = [ lib.maintainers.vbgl ];
-    inherit (ocaml.meta) platforms;
-  };
-}
diff --git a/pkgs/development/ocaml-modules/dns/certify.nix b/pkgs/development/ocaml-modules/dns/certify.nix
index 3df90df3445a..56d9c2faf654 100644
--- a/pkgs/development/ocaml-modules/dns/certify.nix
+++ b/pkgs/development/ocaml-modules/dns/certify.nix
@@ -1,6 +1,6 @@
-{ buildDunePackage, dns, dns-tsig, dns-mirage, randomconv, x509
+{ lib, buildDunePackage, dns, dns-tsig, dns-mirage, randomconv, x509
 , mirage-random, mirage-time, mirage-clock
-, mirage-crypto-pk, mirage-crypto-rng, mirage-crypto-ec, lwt
+, mirage-crypto-pk, mirage-crypto-rng, mirage-crypto-ec, lwt, logs, cmdliner_1_1, cmdliner
 , tcpip, callPackage
 }:
 
@@ -18,7 +18,7 @@ buildDunePackage {
     mirage-random
     mirage-time
     mirage-clock
-    (callPackage ./logs.nix {  })
+    logs
     mirage-crypto-pk
     mirage-crypto-rng
     mirage-crypto-ec
diff --git a/pkgs/development/ocaml-modules/dns/cli.nix b/pkgs/development/ocaml-modules/dns/cli.nix
index 45194d25b5cd..8cc6f048073e 100644
--- a/pkgs/development/ocaml-modules/dns/cli.nix
+++ b/pkgs/development/ocaml-modules/dns/cli.nix
@@ -1,9 +1,8 @@
 { buildDunePackage, dns, dns-tsig, dns-client, dns-server, dns-certify, dnssec
-, cmdliner_1_1, fpath, x509, mirage-crypto, mirage-crypto-pk
-, mirage-crypto-rng, hex, ptime, mtime, ipaddr, lwt
-, randomconv, alcotest, callPackage
+, cmdliner_1_1, cmdliner, fpath, x509, mirage-crypto, mirage-crypto-pk
+, mirage-crypto-rng, hex, ptime, mtime, ipaddr, lwt, bos, logs, fmt
+, randomconv, alcotest, lib
 }:
-
 buildDunePackage {
   pname = "dns-cli";
 
@@ -20,19 +19,18 @@ buildDunePackage {
     dns-client
     dns-server
     dns-certify
-    # using call package as outlined in https://nixos.wiki/wiki/Nixpkgs/Modifying_Packages
-    (callPackage ./bos.nix {} )
+    bos
     cmdliner_1_1
     fpath
     x509
     mirage-crypto
     mirage-crypto-pk
     mirage-crypto-rng
+    fmt
+    logs
     hex
     ptime
     mtime
-    (callPackage ./logs.nix {})
-    (callPackage ./fmt.nix {})
     ipaddr
     lwt
     randomconv
diff --git a/pkgs/development/ocaml-modules/dns/client.nix b/pkgs/development/ocaml-modules/dns/client.nix
index 4d77869825db..4672d0e6d367 100644
--- a/pkgs/development/ocaml-modules/dns/client.nix
+++ b/pkgs/development/ocaml-modules/dns/client.nix
@@ -1,6 +1,6 @@
 { lib, buildDunePackage, dns, lwt, mirage-clock, mirage-time, callPackage
-, mirage-random, mirage-crypto-rng, mtime, randomconv
-, cstruct, rresult, domain-name, ipaddr, alcotest
+, mirage-random, mirage-crypto-rng, mtime, randomconv, cmdliner_1_1
+, cstruct, rresult, domain-name, ipaddr, alcotest, logs, fmt, cmdliner
 , ca-certs, ca-certs-nss
 , happy-eyeballs
 , tcpip
@@ -11,12 +11,27 @@ buildDunePackage {
   pname = "dns-client";
   inherit (dns) src version;
 
-  propagatedBuildInputs = [ cstruct (callPackage ./fmt.nix { } ) (callPackage
-                            ./logs.nix {}) dns randomconv domain-name ipaddr lwt
-                            mirage-random mirage-time mirage-clock ca-certs
-                            ca-certs-nss happy-eyeballs tcpip tls tls-mirage
-                            mtime mirage-crypto-rng ]; checkInputs = [ alcotest
-                            ]; doCheck = true;
+  propagatedBuildInputs = [ cstruct
+                            logs
+                            fmt
+                            dns
+                            randomconv
+                            domain-name
+                            ipaddr
+                            lwt
+                            mirage-random
+                            mirage-time
+                            mirage-clock
+                            ca-certs-nss
+                            ca-certs
+                            happy-eyeballs
+                            tcpip
+                            tls
+                            tls-mirage
+                            mtime
+                            mirage-crypto-rng ];
+  checkInputs = [ alcotest ];
+  doCheck = true;
 
   meta = dns.meta // {
     description = "Pure DNS resolver API";
diff --git a/pkgs/development/ocaml-modules/dns/default.nix b/pkgs/development/ocaml-modules/dns/default.nix
index 273c2a18deda..bb51578b727a 100644
--- a/pkgs/development/ocaml-modules/dns/default.nix
+++ b/pkgs/development/ocaml-modules/dns/default.nix
@@ -1,7 +1,8 @@
-{ lib, buildDunePackage, fetchurl, alcotest
+{ lib, buildDunePackage, fetchurl, alcotest, logs, fmt, cmdliner_1_1, cmdliner
 , cstruct, domain-name, duration, gmap, ipaddr, lru, metrics, ptime, base64, callPackage
 }:
 
+
 buildDunePackage rec {
   pname = "dns";
   version = "6.2.2";
@@ -13,7 +14,19 @@ buildDunePackage rec {
     sha256 = "sha256-U4QkRq+suFJRoaRkP6dOGFZx0Pjq87wAgOhfOqzJwn8=";
   };
 
-  propagatedBuildInputs = [ (callPackage ./fmt.nix {}) (callPackage ./logs.nix {}) ptime domain-name gmap cstruct ipaddr lru duration metrics base64 ];
+  propagatedBuildInputs = [
+    logs
+    fmt
+    ptime
+    domain-name
+    gmap
+    cstruct
+    ipaddr
+    lru
+    duration
+    metrics
+    base64
+  ];
 
   doCheck = true;
   checkInputs = [ alcotest ];
diff --git a/pkgs/development/ocaml-modules/dns/fmt.nix b/pkgs/development/ocaml-modules/dns/fmt.nix
deleted file mode 100644
index b102a2231a95..000000000000
--- a/pkgs/development/ocaml-modules/dns/fmt.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ lib, stdenv, fetchurl, ocaml, findlib, ocamlbuild, topkg, cmdliner_1_1, seq, stdlib-shims }:
-
-if lib.versionOlder ocaml.version "4.05"
-then throw "fmt is not available for OCaml ${ocaml.version}"
-else
-
-stdenv.mkDerivation rec {
-  version = "0.8.9";
-  pname = "ocaml${ocaml.version}-fmt";
-
-  src = fetchurl {
-    url = "https://erratique.ch/software/fmt/releases/fmt-${version}.tbz";
-    sha256 = "0gkkkj4x678vxdda4xaw2dd44qjacavsvn5nx8gydfwah6pjbkxk";
-  };
-
-  nativeBuildInputs = [ ocaml findlib ocamlbuild topkg ];
-  buildInputs = [ cmdliner_1_1 topkg ];
-  propagatedBuildInputs = [ seq stdlib-shims ];
-
-  strictDeps = true;
-
-  inherit (topkg) buildPhase installPhase;
-
-  meta = with lib; {
-    homepage = "https://erratique.ch/software/fmt";
-    license = licenses.isc;
-    description = "OCaml Format pretty-printer combinators";
-    inherit (ocaml.meta) platforms;
-    maintainers = [ maintainers.vbgl ];
-  };
-}
diff --git a/pkgs/development/ocaml-modules/dns/logs.nix b/pkgs/development/ocaml-modules/dns/logs.nix
deleted file mode 100644
index 1d4ac3605aea..000000000000
--- a/pkgs/development/ocaml-modules/dns/logs.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{ lib, stdenv, fetchurl, ocaml, findlib, ocamlbuild
-, topkg, result, lwt, cmdliner_1_1, callPackage
-, js_of_ocaml
-, jsooSupport ? true
-}:
-let
-  pname = "logs";
-  webpage = "https://erratique.ch/software/${pname}";
-in
-
-if lib.versionOlder ocaml.version "4.03"
-then throw "logs is not available for OCaml ${ocaml.version}"
-else
-
-stdenv.mkDerivation rec {
-  name = "ocaml${ocaml.version}-${pname}-${version}";
-  version = "0.7.0";
-
-  src = fetchurl {
-    url = "${webpage}/releases/${pname}-${version}.tbz";
-    sha256 = "1jnmd675wmsmdwyb5mx5b0ac66g4c6gpv5s4mrx2j6pb0wla1x46";
-  };
-
-  nativeBuildInputs = [ ocaml findlib ocamlbuild topkg ];
-  buildInputs = [ (callPackage ./fmt.nix {} ) cmdliner_1_1 lwt topkg ]
-    ++ lib.optional jsooSupport js_of_ocaml;
-  propagatedBuildInputs = [ result ];
-
-  strictDeps = true;
-
-  buildPhase = "${topkg.run} build --with-js_of_ocaml ${lib.boolToString jsooSupport}";
-
-  inherit (topkg) installPhase;
-
-  meta = with lib; {
-    description = "Logging infrastructure for OCaml";
-    homepage = webpage;
-    inherit (ocaml.meta) platforms;
-    maintainers = [ maintainers.sternenseemann ];
-    license = licenses.isc;
-  };
-}
diff --git a/pkgs/development/ocaml-modules/dns/resolver.nix b/pkgs/development/ocaml-modules/dns/resolver.nix
index a4f5eaf1b71a..22b816605d14 100644
--- a/pkgs/development/ocaml-modules/dns/resolver.nix
+++ b/pkgs/development/ocaml-modules/dns/resolver.nix
@@ -1,4 +1,4 @@
-{ buildDunePackage, dns, dns-server, dns-mirage, lru, duration
+{ buildDunePackage, dns, dns-server, dns-mirage, dnssec, lru, duration
 , randomconv, lwt, mirage-time, mirage-clock, mirage-random
 , tcpip, tls, tls-mirage
 , alcotest
@@ -23,6 +23,7 @@ buildDunePackage {
     tcpip
     tls
     tls-mirage
+    dnssec
   ];
 
   doCheck = true;
diff --git a/pkgs/development/ocaml-modules/dns/sec.nix b/pkgs/development/ocaml-modules/dns/sec.nix
index c83a2bd25cfe..3e72d6abd9c4 100644
--- a/pkgs/development/ocaml-modules/dns/sec.nix
+++ b/pkgs/development/ocaml-modules/dns/sec.nix
@@ -1,6 +1,6 @@
-{ buildDunePackage, dns, dns-server, dns-mirage, lru, duration, base64, cstruct
+{ lib, buildDunePackage, dns, dns-server, dns-mirage, lru, duration, base64, cstruct
 , randomconv, lwt, mirage-crypto, mirage-crypto-pk, mirage-crypto-ec
-, tcpip, tls, tls-mirage, domain-name
+, tcpip, tls, tls-mirage, domain-name, logs, cmdliner_1_1, cmdliner
 , alcotest, callPackage
 }:
 
@@ -14,7 +14,9 @@ buildDunePackage {
     mirage-crypto
     mirage-crypto-pk
     mirage-crypto-ec
-    (callPackage ./logs.nix {} )
+    (logs.overrideAttrs (old: {
+      buildInputs = [cmdliner_1_1] ++ lib.lists.remove cmdliner old.buildInputs;
+    }))
     dns
     domain-name
   ];
@@ -25,7 +27,7 @@ buildDunePackage {
     dns
     mirage-crypto-pk
     base64
-    (callPackage ./logs.nix {} )
+    logs
   ];
 
   meta = dns.meta // {
diff --git a/pkgs/development/ocaml-modules/dns/stub.nix b/pkgs/development/ocaml-modules/dns/stub.nix
index 17d5c0029b1d..759412bd57e7 100644
--- a/pkgs/development/ocaml-modules/dns/stub.nix
+++ b/pkgs/development/ocaml-modules/dns/stub.nix
@@ -1,4 +1,4 @@
-{ buildDunePackage, dns, dns-client, dns-mirage, dns-resolver, dns-tsig
+{ buildDunePackage, dns, dns-client, dns-mirage, dns-resolver, dns-tsig, dnssec
 , dns-server, duration, randomconv, lwt, mirage-time, mirage-clock
 , mirage-random, tcpip, metrics
 }:
@@ -15,6 +15,7 @@ buildDunePackage {
     dns-resolver
     dns-tsig
     dns-server
+    dnssec
     duration
     randomconv
     lwt
diff --git a/pkgs/development/ocaml-modules/emile/default.nix b/pkgs/development/ocaml-modules/emile/default.nix
index d296e3de967b..767435dbb19e 100644
--- a/pkgs/development/ocaml-modules/emile/default.nix
+++ b/pkgs/development/ocaml-modules/emile/default.nix
@@ -1,6 +1,6 @@
 { lib, buildDunePackage, fetchurl, ocaml
 , angstrom, ipaddr, base64, pecu, uutf
-, alcotest, cmdliner
+, alcotest, cmdliner_1_1
 }:
 
 buildDunePackage rec {
@@ -14,7 +14,7 @@ buildDunePackage rec {
     sha256 = "0r1141makr0b900aby1gn0fccjv1qcqgyxib3bzq8fxmjqwjan8p";
   };
 
-  buildInputs = [ cmdliner ];
+  buildInputs = [ cmdliner_1_1 ];
 
   propagatedBuildInputs = [
     angstrom
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index da6cb69b8221..b2bce2614bd1 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -511,6 +511,10 @@ let
 
     happy-eyeballs = callPackage ../development/ocaml-modules/happy-eyeballs { };
 
+    happy-eyeballs-lwt = callPackage ../development/ocaml-modules/happy-eyeballs/lwt.nix { };
+
+    happy-eyeballs-mirage = callPackage ../development/ocaml-modules/happy-eyeballs/mirage.nix {  };
+
     hashcons = callPackage ../development/ocaml-modules/hashcons { };
 
     herelib = callPackage ../development/ocaml-modules/herelib { };
@@ -563,16 +567,14 @@ let
       git-binary = pkgs.git;
     };
 
-    git-cohttp = callPackage ../development/ocaml-modules/git/cohttp.nix { };
-
-    git-cohttp-unix = callPackage ../development/ocaml-modules/git/cohttp-unix.nix { };
-
     git-paf = callPackage ../development/ocaml-modules/git/paf.nix { };
 
     git-unix = callPackage ../development/ocaml-modules/git/unix.nix {
       git-binary = pkgs.git;
     };
 
+    git-mirage = callPackage ../development/ocaml-modules/git/mirage.nix { };
+
     gmetadom = callPackage ../development/ocaml-modules/gmetadom { };
 
     graphics =
@@ -614,8 +616,6 @@ let
 
     irmin-http = callPackage ../development/ocaml-modules/irmin/http.nix { };
 
-    irmin-layers = callPackage ../development/ocaml-modules/irmin/layers.nix { };
-
     irmin-mirage = callPackage ../development/ocaml-modules/irmin/mirage.nix { };
 
     irmin-mirage-git = callPackage ../development/ocaml-modules/irmin/mirage-git.nix { };
@@ -628,6 +628,8 @@ let
 
     irmin-unix = callPackage ../development/ocaml-modules/irmin/unix.nix { };
 
+    irmin-tezos = callPackage ../development/ocaml-modules/irmin/tezos.nix { };
+
     irmin-watcher = callPackage ../development/ocaml-modules/irmin-watcher { };
 
     jingoo = callPackage ../development/ocaml-modules/jingoo { };
@@ -817,6 +819,8 @@ let
 
     mimic = callPackage ../development/ocaml-modules/mimic { };
 
+    mimic-happy-eyeballs = callPackage ../development/ocaml-modules/mimic/happy-eyeballs.nix { };
+
     minisat = callPackage ../development/ocaml-modules/minisat { };
 
     mirage = callPackage ../development/ocaml-modules/mirage { };
@@ -837,7 +841,7 @@ let
 
     mirage-clock = callPackage ../development/ocaml-modules/mirage-clock { };
 
-    mirage-clock-freestanding = callPackage ../development/ocaml-modules/mirage-clock/freestanding.nix { };
+    mirage-clock-solo5 = callPackage ../development/ocaml-modules/mirage-clock/solo5.nix { };
 
     mirage-clock-unix = callPackage ../development/ocaml-modules/mirage-clock/unix.nix { };
 
@@ -1413,6 +1417,8 @@ let
 
     theora = callPackage ../development/ocaml-modules/theora { };
 
+    tezos-base58 = callPackage ../development/ocaml-modules/tezos-base58 { };
+
     toml = callPackage ../development/ocaml-modules/toml { };
 
     topkg = callPackage ../development/ocaml-modules/topkg { };
