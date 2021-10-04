From: "Joseph Lucas" <lucas.jojo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] taler-exchange: 0.8.3 -> 0.8.5 and taler-merchant: 0.8.2 -> 0.8.3
Date: Mon, 04 Oct 2021 12:48:28 +0000
Message-ID: <140477.patch.7e27427b49bb@nixpkgs.nixlore.dev>
In-Reply-To: <140477@nixpkgs.nixlore.dev>
References: <140477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140477/commits/7e27427b49bb8374e4270566856a115a90307d15
X-GitHub-Login: JosephLucas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/taler/default.nix | 48 ++++++++++---------
 .../taler/disable-test_bank_api_with_fakebank | 12 -----
 ...sable-test_taler_exchange_httpd_restart.sh | 14 ------
 .../networking/taler/fix-some-test-paths      | 38 ---------------
 4 files changed, 25 insertions(+), 87 deletions(-)
 delete mode 100644 pkgs/applications/networking/taler/disable-test_bank_api_with_fakebank
 delete mode 100644 pkgs/applications/networking/taler/disable-test_taler_exchange_httpd_restart.sh
 delete mode 100644 pkgs/applications/networking/taler/fix-some-test-paths

diff --git a/pkgs/applications/networking/taler/default.nix b/pkgs/applications/networking/taler/default.nix
index b706057408c5..191b845f1594 100644
--- a/pkgs/applications/networking/taler/default.nix
+++ b/pkgs/applications/networking/taler/default.nix
@@ -1,25 +1,16 @@
 { lib, stdenv, fetchurl, curl, gnunet, jansson, libgcrypt, libmicrohttpd
-, qrencode, libsodium, libtool, pkg-config, postgresql, sqlite, autoreconfHook, jinja2, recutils, wget, jq}:
+, qrencode, libsodium, libtool, pkg-config, postgresql, sqlite, autoreconfHook, jinja2, recutils, wget, jq, gettext, texinfo}:
 
 let
   gnunet' = gnunet.override { postgresqlSupport = true; };
 in rec {
   taler-exchange = stdenv.mkDerivation rec {
     pname = "taler-exchange";
-    # version = "0.8.4"; # needs gnunet 0.15.3 and conflicts with back dependency anastasis
-    version = "0.8.3";
+    version = "0.8.5";
     src = fetchurl {
       url = "http://ftp.gnu.org/gnu/taler/${pname}-${version}.tar.gz";
-      sha256 = "sha256-z411rAf2Kr0cNYivLjeKwNuty9tcNz9OudpMcz+cwpA=";
+      sha256 = "sha256-jehQKkDYdDkEXen/LSn0gZi4tYpykYM92W35ZbSLNj4=";
     };
-    patches = [
-      ./fix-some-test-paths
-      # Disable two tests
-      # This one was throwing an error
-      ./disable-test_taler_exchange_httpd_restart.sh
-      # This one was failing
-      ./disable-test_bank_api_with_fakebank
-    ];
     postPatch = ''
         find . -name '*.sh' -exec sed -i 's%#!/bin/bash%#!${stdenv.shell}%g' {} \;
       '';
@@ -36,12 +27,12 @@ in rec {
       curl
       jinja2
       recutils
+      gettext
+      texinfo # Fix 'makeinfo' is missing on your system.
     ];
     propagatedBuildInputs = [ gnunet' ];
-    configureFlags = [ "--with-gnunet=${gnunet'}/bin" ]; # GNUNETPFX
+    configureFlags = [ "--with-gnunet=${gnunet'}" ];
     checkInputs = [ wget curl ];
-    # NB: with version 0.8.4, at least one test is expecting a postgres DB during checkphase
-    doCheck = true;
     meta = with lib; {
       description = ''
         Taler is an electronic payment system providing the ability to pay
@@ -57,35 +48,46 @@ in rec {
       license = licenses.agpl3Plus;
       platforms = platforms.gnu ++ platforms.linux;
     };
+    # FIXME: at least one test wants to access a postgres db:
+    # `ERROR Database connection to 'postgres:///talercheck' failed: could not connect to server: No such file or directory`
+    doInstallCheck = false;
+    installCheck = ''
+      make check
+      '';
   };
 
   taler-merchant = stdenv.mkDerivation rec {
     pname = "taler-merchant";
-    version = "0.8.2";
-    # version = "0.8.3"; needs gnunet 0.15.3
+    version = "0.8.3";
     src = fetchurl {
       url = "http://ftp.gnu.org/gnu/taler/${pname}-${version}.tar.gz";
-      sha256 = "sha256-t841AQZS1H4joIuryxcEZkdSl/+Fd8dnvzGgEkvxiXs=";
+      sha256 = "sha256-n7YjJfY8HZevk9o4XbXs6isGFHLmusjCfEb+9maAK0U=";
     };
     postPatch = ''
         find . -name '*.sh' -exec sed -i 's%#!/bin/bash%#!${stdenv.shell}%g' {} \;
       '';
-    nativeBuildInputs = [ pkg-config ];
-    buildInputs = taler-exchange.buildInputs ++ [ qrencode taler-exchange
+    nativeBuildInputs = [ pkg-config autoreconfHook ];
+    buildInputs = taler-exchange.buildInputs ++ [
+      qrencode
+      taler-exchange
       # for ltdl.h
       libtool
     ];
     propagatedBuildInputs = [ gnunet' ];
     configureFlags = [
-      "--with-gnunet=${gnunet'}/bin" # GNUNETPFX
-      "--with-exchange=${taler-exchange}/bin" # EXCHANGEPFX
+      "--with-gnunet=${gnunet'}"
+      "--with-exchange=${taler-exchange}"
   ];
     preCheck = ''
         find . -name '*.sh' -exec sed -i 's%#!/bin/bash%#!${stdenv.shell}%g' {} \;
         find . -name '*.sh' -exec sed -i 's%#!/usr/bin/env bash%#!${stdenv.shell}%g' {} \;
       '';
-    doCheck = true;
+    doCheck = false; # `make check` is meant to be run after installation
     checkInputs = [ jq ];
+    doInstallCheck = true;
+    installCheck = ''
+      make check
+      '';
     meta = with lib; {
       description = ''
         This is the GNU Taler merchant backend. It provides the logic that should run
diff --git a/pkgs/applications/networking/taler/disable-test_bank_api_with_fakebank b/pkgs/applications/networking/taler/disable-test_bank_api_with_fakebank
deleted file mode 100644
index 60c5f658766e..000000000000
--- a/pkgs/applications/networking/taler/disable-test_bank_api_with_fakebank
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/src/testing/Makefile.am b/src/testing/Makefile.am
-index 7fa7ef3..98869b7 100644
---- a/src/testing/Makefile.am
-+++ b/src/testing/Makefile.am
-@@ -130,7 +130,6 @@ AM_TESTS_ENVIRONMENT=export TALER_PREFIX=$${TALER_PREFIX:-@libdir@};export PATH=
- check_PROGRAMS = \
-   test_auditor_api \
-   test_auditor_api_version \
--  test_bank_api_with_fakebank \
-   test_bank_api_with_pybank \
-   test_bank_api_with_nexus \
-   test_exchange_api \
diff --git a/pkgs/applications/networking/taler/disable-test_taler_exchange_httpd_restart.sh b/pkgs/applications/networking/taler/disable-test_taler_exchange_httpd_restart.sh
deleted file mode 100644
index 51b9e413fecf..000000000000
--- a/pkgs/applications/networking/taler/disable-test_taler_exchange_httpd_restart.sh
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/src/exchange/Makefile.am b/src/exchange/Makefile.am
-index 4c1f26d..229f124 100644
---- a/src/exchange/Makefile.am
-+++ b/src/exchange/Makefile.am
-@@ -130,8 +130,7 @@ taler_exchange_httpd_LDADD = \
- AM_TESTS_ENVIRONMENT=export TALER_PREFIX=$${TALER_PREFIX:-@libdir@};export PATH=$${TALER_PREFIX:-@prefix@}/bin:$$PATH;
- 
- check_SCRIPTS = \
--  test_taler_exchange_httpd.sh \
--  test_taler_exchange_httpd_restart.sh
-+  test_taler_exchange_httpd.sh
- if HAVE_EXPENSIVE_TESTS
- check_SCRIPTS += \
-   test_taler_exchange_httpd_afl.sh
diff --git a/pkgs/applications/networking/taler/fix-some-test-paths b/pkgs/applications/networking/taler/fix-some-test-paths
deleted file mode 100644
index 3f9c024c2d5c..000000000000
--- a/pkgs/applications/networking/taler/fix-some-test-paths
+++ /dev/null
@@ -1,38 +0,0 @@
-diff --git a/src/bank-lib/test_bank.sh b/src/bank-lib/test_bank.sh
-index 694fb82..8abe17c 100755
---- a/src/bank-lib/test_bank.sh
-+++ b/src/bank-lib/test_bank.sh
-@@ -17,7 +17,7 @@ trap cleanup EXIT
- 
- echo -n "Launching bank..."
- 
--taler-fakebank-run -c test_bank.conf -L DEBUG &> bank.log &
-+./taler-fakebank-run -c test_bank.conf -L DEBUG &> bank.log &
- 
- # Wait for bank to be available (usually the slowest)
- for n in `seq 1 50`
-@@ -40,7 +40,7 @@ echo "OK"
- 
- echo -n "Making wire transfer to exchange ..."
- 
--taler-exchange-wire-gateway-client \
-+./taler-exchange-wire-gateway-client \
-     -b http://localhost:8899/exchange/ \
-     -S 0ZSX8SH0M30KHX8K3Y1DAMVGDQV82XEF9DG1HC4QMQ3QWYT4AF00 \
-     -D payto://x-taler-bank/localhost:8899/user \
-diff --git a/src/exchange/test_taler_exchange_httpd.sh b/src/exchange/test_taler_exchange_httpd.sh
-index e8dc46a..b92f423 100755
---- a/src/exchange/test_taler_exchange_httpd.sh
-+++ b/src/exchange/test_taler_exchange_httpd.sh
-@@ -30,9 +30,9 @@ PREFIX=
- #PREFIX="valgrind --leak-check=yes --track-fds=yes --error-exitcode=1 --log-file=valgrind.%p"
- 
- # Setup database
--taler-exchange-dbinit -c test_taler_exchange_httpd.conf &> /dev/null
-+./taler-exchange-dbinit -c ./test_taler_exchange_httpd.conf &> /dev/null
- # Run Exchange HTTPD (in background)
--$PREFIX taler-exchange-httpd -c test_taler_exchange_httpd.conf 2> test-exchange.log &
-+$PREFIX ./taler-exchange-httpd -c ./test_taler_exchange_httpd.conf 2> test-exchange.log &
- 
- # Give HTTP time to start
- 
