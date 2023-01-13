From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_054/100]_ocamlPackages.dns:_6.3.0_=E2=86=92_6.4.1?=
Date: Fri, 13 Jan 2023 13:01:31 +0000
Message-ID: <210527.patch.99749a41ee9a@nixpkgs.nixlore.dev>
In-Reply-To: <210527@nixpkgs.nixlore.dev>
References: <210527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210527/commits/99749a41ee9aa0ebd24a1980dd3bdf588082414d
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ocamlPackages.happy-eyeballs: 0.3.0 → 0.4.0
---
 pkgs/development/ocaml-modules/dns/certify.nix            | 1 +
 pkgs/development/ocaml-modules/dns/cli.nix                | 1 +
 pkgs/development/ocaml-modules/dns/client.nix             | 1 +
 pkgs/development/ocaml-modules/dns/default.nix            | 5 +++--
 pkgs/development/ocaml-modules/dns/dnssec.nix             | 1 +
 pkgs/development/ocaml-modules/dns/mirage.nix             | 1 +
 pkgs/development/ocaml-modules/dns/resolver.nix           | 1 +
 pkgs/development/ocaml-modules/dns/server.nix             | 1 +
 pkgs/development/ocaml-modules/dns/stub.nix               | 1 +
 pkgs/development/ocaml-modules/dns/tsig.nix               | 1 +
 pkgs/development/ocaml-modules/happy-eyeballs/default.nix | 4 ++--
 pkgs/development/ocaml-modules/happy-eyeballs/lwt.nix     | 1 +
 pkgs/development/ocaml-modules/happy-eyeballs/mirage.nix  | 1 +
 13 files changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/dns/certify.nix b/pkgs/development/ocaml-modules/dns/certify.nix
index ff98b5508617..3260e139fbbb 100644
--- a/pkgs/development/ocaml-modules/dns/certify.nix
+++ b/pkgs/development/ocaml-modules/dns/certify.nix
@@ -8,6 +8,7 @@ buildDunePackage {
   pname = "dns-certify";
 
   inherit (dns) version src;
+  duneVersion = "3";
 
   propagatedBuildInputs = [
     dns
diff --git a/pkgs/development/ocaml-modules/dns/cli.nix b/pkgs/development/ocaml-modules/dns/cli.nix
index fd54d9c8c86f..6e23eeecba97 100644
--- a/pkgs/development/ocaml-modules/dns/cli.nix
+++ b/pkgs/development/ocaml-modules/dns/cli.nix
@@ -10,6 +10,7 @@ buildDunePackage {
   minimalOCamlVersion = "4.08";
 
   inherit (dns) version src;
+  duneVersion = "3";
 
   # no need to propagate as this is primarily
   # an executable package
diff --git a/pkgs/development/ocaml-modules/dns/client.nix b/pkgs/development/ocaml-modules/dns/client.nix
index 6ef93dc4ad1d..bfcde93bbf83 100644
--- a/pkgs/development/ocaml-modules/dns/client.nix
+++ b/pkgs/development/ocaml-modules/dns/client.nix
@@ -10,6 +10,7 @@
 buildDunePackage {
   pname = "dns-client";
   inherit (dns) src version;
+  duneVersion = "3";
 
   propagatedBuildInputs = [ cstruct fmt logs dns randomconv domain-name ipaddr
                             lwt mirage-random mirage-time mirage-clock
diff --git a/pkgs/development/ocaml-modules/dns/default.nix b/pkgs/development/ocaml-modules/dns/default.nix
index 174adce4320f..70e3b4435370 100644
--- a/pkgs/development/ocaml-modules/dns/default.nix
+++ b/pkgs/development/ocaml-modules/dns/default.nix
@@ -5,13 +5,14 @@
 
 buildDunePackage rec {
   pname = "dns";
-  version = "6.3.0";
+  version = "6.4.1";
 
   minimalOCamlVersion = "4.08";
+  duneVersion = "3";
 
   src = fetchurl {
     url = "https://github.com/mirage/ocaml-dns/releases/download/v${version}/dns-${version}.tbz";
-    sha256 = "sha256-3EAjenN9EIi4PsXCZDevmEPDaS4xbESbcbB7pFgwc1E=";
+    hash = "sha256-omG0fKZAHGc+4ERC8cyK47jeEkiBZkB+1fz46j6SDno=";
   };
 
   propagatedBuildInputs = [ fmt logs ptime domain-name gmap cstruct ipaddr lru duration metrics base64 ];
diff --git a/pkgs/development/ocaml-modules/dns/dnssec.nix b/pkgs/development/ocaml-modules/dns/dnssec.nix
index 06fe3f057eb5..3e6acc474b3e 100644
--- a/pkgs/development/ocaml-modules/dns/dnssec.nix
+++ b/pkgs/development/ocaml-modules/dns/dnssec.nix
@@ -7,6 +7,7 @@ buildDunePackage {
   pname = "dnssec";
 
   inherit (dns) version src;
+  duneVersion = "3";
 
   propagatedBuildInputs = [
     cstruct
diff --git a/pkgs/development/ocaml-modules/dns/mirage.nix b/pkgs/development/ocaml-modules/dns/mirage.nix
index 3c69788e634d..640578831b22 100644
--- a/pkgs/development/ocaml-modules/dns/mirage.nix
+++ b/pkgs/development/ocaml-modules/dns/mirage.nix
@@ -4,6 +4,7 @@ buildDunePackage {
   pname = "dns-mirage";
 
   inherit (dns) version src;
+  duneVersion = "3";
 
   propagatedBuildInputs = [
     dns
diff --git a/pkgs/development/ocaml-modules/dns/resolver.nix b/pkgs/development/ocaml-modules/dns/resolver.nix
index a262280a460a..0ee30835588d 100644
--- a/pkgs/development/ocaml-modules/dns/resolver.nix
+++ b/pkgs/development/ocaml-modules/dns/resolver.nix
@@ -8,6 +8,7 @@ buildDunePackage {
   pname = "dns-resolver";
 
   inherit (dns) version src;
+  duneVersion = "3";
 
   propagatedBuildInputs = [
     dns
diff --git a/pkgs/development/ocaml-modules/dns/server.nix b/pkgs/development/ocaml-modules/dns/server.nix
index 8570bb2491ef..794aea363bb9 100644
--- a/pkgs/development/ocaml-modules/dns/server.nix
+++ b/pkgs/development/ocaml-modules/dns/server.nix
@@ -7,6 +7,7 @@ buildDunePackage {
   pname = "dns-server";
 
   inherit (dns) version src;
+  duneVersion = "3";
 
   propagatedBuildInputs = [
     dns
diff --git a/pkgs/development/ocaml-modules/dns/stub.nix b/pkgs/development/ocaml-modules/dns/stub.nix
index 17d5c0029b1d..943d28a57c5b 100644
--- a/pkgs/development/ocaml-modules/dns/stub.nix
+++ b/pkgs/development/ocaml-modules/dns/stub.nix
@@ -7,6 +7,7 @@ buildDunePackage {
   pname = "dns-stub";
 
   inherit (dns) version src;
+  duneVersion = "3";
 
   propagatedBuildInputs = [
     dns
diff --git a/pkgs/development/ocaml-modules/dns/tsig.nix b/pkgs/development/ocaml-modules/dns/tsig.nix
index 9ca078674a96..3ecc90d39853 100644
--- a/pkgs/development/ocaml-modules/dns/tsig.nix
+++ b/pkgs/development/ocaml-modules/dns/tsig.nix
@@ -4,6 +4,7 @@ buildDunePackage {
   pname = "dns-tsig";
 
   inherit (dns) version src;
+  duneVersion = "3";
 
   propagatedBuildInputs = [
     mirage-crypto
diff --git a/pkgs/development/ocaml-modules/happy-eyeballs/default.nix b/pkgs/development/ocaml-modules/happy-eyeballs/default.nix
index 0c3109106c3d..d5b0691fdffa 100644
--- a/pkgs/development/ocaml-modules/happy-eyeballs/default.nix
+++ b/pkgs/development/ocaml-modules/happy-eyeballs/default.nix
@@ -4,13 +4,13 @@
 
 buildDunePackage rec {
   pname = "happy-eyeballs";
-  version = "0.3.0";
+  version = "0.4.0";
 
   minimalOCamlVersion = "4.08";
 
   src = fetchurl {
     url = "https://github.com/roburio/happy-eyeballs/releases/download/v${version}/happy-eyeballs-${version}.tbz";
-    sha256 = "17mnid1gvq1ml1zmqzn0m6jmrqw4kqdrjqrdsrphl5kxxyhs03m6";
+    hash = "sha256-gR9q4J/DnYJz8oYmk/wy17h4F6wxbllba/gkor5i1nQ=";
   };
 
   strictDeps = true;
diff --git a/pkgs/development/ocaml-modules/happy-eyeballs/lwt.nix b/pkgs/development/ocaml-modules/happy-eyeballs/lwt.nix
index e9b260b2c144..9160b9233fa5 100644
--- a/pkgs/development/ocaml-modules/happy-eyeballs/lwt.nix
+++ b/pkgs/development/ocaml-modules/happy-eyeballs/lwt.nix
@@ -17,6 +17,7 @@ buildDunePackage {
   inherit (happy-eyeballs) src version;
 
   minimalOCamlVersion = "4.08";
+  duneVersion = "3";
 
   strictDeps = true;
 
diff --git a/pkgs/development/ocaml-modules/happy-eyeballs/mirage.nix b/pkgs/development/ocaml-modules/happy-eyeballs/mirage.nix
index c30348777634..22f17111e44b 100644
--- a/pkgs/development/ocaml-modules/happy-eyeballs/mirage.nix
+++ b/pkgs/development/ocaml-modules/happy-eyeballs/mirage.nix
@@ -19,6 +19,7 @@ buildDunePackage {
   inherit (happy-eyeballs) src version;
 
   minimalOCamlVersion = "4.08";
+  duneVersion = "3";
 
   strictDeps = true;
 
