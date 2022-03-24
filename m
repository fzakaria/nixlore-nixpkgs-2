From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/46] ocamlPackages.dns: 5.0.1 -> 6.2.2
Date: Thu, 24 Mar 2022 17:37:10 +0000
Message-ID: <165661.patch.4d261f3ad73f@nixpkgs.nixlore.dev>
In-Reply-To: <165661@nixpkgs.nixlore.dev>
References: <165661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165661/commits/4d261f3ad73f0e7349eb406dee6e6f53ec6a9877
X-GitHub-Login: StridBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/dns/cli.nix    |  3 +-
 pkgs/development/ocaml-modules/dns/client.nix | 33 +++++++++++++++----
 .../development/ocaml-modules/dns/default.nix | 11 ++++---
 pkgs/development/ocaml-modules/dns/dnssec.nix | 26 +++++++++++++++
 pkgs/development/ocaml-modules/dns/mirage.nix |  3 +-
 .../ocaml-modules/dns/resolver.nix            |  4 ++-
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 7 files changed, 68 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/development/ocaml-modules/dns/dnssec.nix

diff --git a/pkgs/development/ocaml-modules/dns/cli.nix b/pkgs/development/ocaml-modules/dns/cli.nix
index f9fc8e21d2b4..8d3990381e9f 100644
--- a/pkgs/development/ocaml-modules/dns/cli.nix
+++ b/pkgs/development/ocaml-modules/dns/cli.nix
@@ -1,7 +1,7 @@
 { buildDunePackage, dns, dns-tsig, dns-client, dns-server, dns-certify
 , rresult, bos, cmdliner, fpath, x509, mirage-crypto, mirage-crypto-pk
 , mirage-crypto-rng, hex, ptime, mtime, logs, fmt, ipaddr, lwt
-, randomconv, alcotest
+, randomconv, alcotest, dnssec
 }:
 
 buildDunePackage {
@@ -35,6 +35,7 @@ buildDunePackage {
     ipaddr
     lwt
     randomconv
+    dnssec
   ];
 
   doCheck = true;
diff --git a/pkgs/development/ocaml-modules/dns/client.nix b/pkgs/development/ocaml-modules/dns/client.nix
index 5178360f7b50..d3b7db716af6 100644
--- a/pkgs/development/ocaml-modules/dns/client.nix
+++ b/pkgs/development/ocaml-modules/dns/client.nix
@@ -1,6 +1,8 @@
-{ lib, buildDunePackage, dns, ocaml_lwt, mirage-clock, mirage-time
-, mirage-random, mirage-stack, mirage-crypto-rng, mtime, randomconv
-, cstruct, fmt, logs, rresult, domain-name, ipaddr, alcotest }:
+{ lib, buildDunePackage, dns, lwt, cstruct, fmt, logs, randomconv
+, domain-name, ipaddr, tcpip, mirage-random, mirage-time, mirage-clock
+, mtime, mirage-crypto-rng, happy-eyeballs, alcotest, tls, tls-mirage
+, x509, ca-certs, ca-certs-nss
+}:
 
 buildDunePackage {
   pname = "dns-client";
@@ -8,9 +10,28 @@ buildDunePackage {
 
   useDune2 = true;
 
-  propagatedBuildInputs = [ cstruct fmt logs dns rresult randomconv domain-name ipaddr
-                            ocaml_lwt mirage-stack mirage-random mirage-time mirage-clock
-                            mtime mirage-crypto-rng ];
+  propagatedBuildInputs = [
+    dns
+    lwt
+    cstruct
+    fmt
+    logs
+    randomconv
+    domain-name
+    ipaddr
+    tcpip
+    mirage-random
+    mirage-time
+    mirage-clock
+    mtime
+    mirage-crypto-rng
+    happy-eyeballs
+    tls
+    tls-mirage
+    x509
+    ca-certs
+    ca-certs-nss
+  ];
   checkInputs = [ alcotest ];
   doCheck = true;
 
diff --git a/pkgs/development/ocaml-modules/dns/default.nix b/pkgs/development/ocaml-modules/dns/default.nix
index 8a5115f10f05..2b02da22dc20 100644
--- a/pkgs/development/ocaml-modules/dns/default.nix
+++ b/pkgs/development/ocaml-modules/dns/default.nix
@@ -1,20 +1,21 @@
 { lib, buildDunePackage, fetchurl, alcotest
 , cstruct, domain-name, duration, gmap, ipaddr, logs, lru, metrics, ptime, rresult, astring, fmt
+, base64
 }:
 
 buildDunePackage rec {
   pname = "dns";
-  version = "5.0.1";
+  version = "6.2.2";
 
   useDune2 = true;
-  minimumOCamlVersion = "4.07";
+  minimumOCamlVersion = "4.08";
 
   src = fetchurl {
-    url = "https://github.com/mirage/ocaml-dns/releases/download/v${version}/dns-v${version}.tbz";
-    sha256 = "72c0a1a91c8e409bd448c8e0ea28d16d13177c326aea403ee1c30ddcb5969adc";
+    url = "https://github.com/mirage/ocaml-dns/releases/download/v${version}/dns-${version}.tbz";
+    sha256 = "sha256-U4QkRq+suFJRoaRkP6dOGFZx0Pjq87wAgOhfOqzJwn8=";
   };
 
-  propagatedBuildInputs = [ rresult astring fmt logs ptime domain-name gmap cstruct ipaddr lru duration metrics ];
+  propagatedBuildInputs = [ rresult astring fmt logs ptime domain-name gmap cstruct ipaddr lru duration metrics base64 ];
 
   doCheck = true;
   checkInputs = lib.optional doCheck alcotest;
diff --git a/pkgs/development/ocaml-modules/dns/dnssec.nix b/pkgs/development/ocaml-modules/dns/dnssec.nix
new file mode 100644
index 000000000000..75f7893f47ff
--- /dev/null
+++ b/pkgs/development/ocaml-modules/dns/dnssec.nix
@@ -0,0 +1,26 @@
+{ lib, buildDunePackage, cstruct, dns
+, mirage-crypto, mirage-crypto-pk, mirage-crypto-ec
+, domain-name, logs, base64, alcotest
+}:
+
+buildDunePackage {
+  pname = "dnssec";
+  inherit (dns) src version;
+
+  propagatedBuildInputs = [
+    cstruct
+    dns
+    mirage-crypto
+    mirage-crypto-pk
+    mirage-crypto-ec
+    domain-name
+    logs
+  ];
+  checkInputs = [ alcotest base64 ];
+  doCheck = false; # broken output diff
+
+  meta = dns.meta // {
+    description = "DNSSec support for OCaml-DNS";
+    maintainers = [ lib.maintainers.ulrikstrid ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/dns/mirage.nix b/pkgs/development/ocaml-modules/dns/mirage.nix
index 4a45abba68e2..283e358e7e13 100644
--- a/pkgs/development/ocaml-modules/dns/mirage.nix
+++ b/pkgs/development/ocaml-modules/dns/mirage.nix
@@ -1,4 +1,4 @@
-{ buildDunePackage, dns, mirage-stack, ipaddr, lwt }:
+{ buildDunePackage, dns, mirage-stack, ipaddr, lwt, tcpip }:
 
 buildDunePackage {
   pname = "dns-mirage";
@@ -9,6 +9,7 @@ buildDunePackage {
     dns
     mirage-stack
     ipaddr
+    tcpip
     lwt
   ];
 
diff --git a/pkgs/development/ocaml-modules/dns/resolver.nix b/pkgs/development/ocaml-modules/dns/resolver.nix
index 121ecb588d02..d2b0cb80bb05 100644
--- a/pkgs/development/ocaml-modules/dns/resolver.nix
+++ b/pkgs/development/ocaml-modules/dns/resolver.nix
@@ -1,6 +1,6 @@
 { buildDunePackage, dns, dns-server, dns-mirage, lru, duration
 , randomconv, lwt, mirage-time, mirage-clock, mirage-random
-, alcotest
+, alcotest, tls-mirage, dnssec
 }:
 
 buildDunePackage {
@@ -19,6 +19,8 @@ buildDunePackage {
     mirage-time
     mirage-clock
     mirage-random
+    tls-mirage
+    dnssec
   ];
 
   doCheck = true;
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 4294a93da739..9be943243361 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -291,6 +291,8 @@ let
 
     dns =  callPackage ../development/ocaml-modules/dns { };
 
+    dnssec = callPackage ../development/ocaml-modules/dns/dnssec.nix { };
+
     dns-certify =  callPackage ../development/ocaml-modules/dns/certify.nix { };
 
     dns-cli =  callPackage ../development/ocaml-modules/dns/cli.nix { };
