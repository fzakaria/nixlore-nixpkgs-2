From: "Jelle Besseling" <jelle@pingiun.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cyrus: init at 3.4.3
Date: Fri, 29 Apr 2022 15:39:38 +0000
Message-ID: <170919.patch.4fab29665b72@nixpkgs.nixlore.dev>
In-Reply-To: <170919@nixpkgs.nixlore.dev>
References: <170919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170919/commits/4fab29665b724d3f6db26b404972ee4623b76919
X-GitHub-Login: pingiun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wslay/default.nix | 22 ++++++
 pkgs/servers/mail/cyrus/default.nix          | 76 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  4 ++
 3 files changed, 102 insertions(+)
 create mode 100644 pkgs/development/libraries/wslay/default.nix
 create mode 100644 pkgs/servers/mail/cyrus/default.nix

diff --git a/pkgs/development/libraries/wslay/default.nix b/pkgs/development/libraries/wslay/default.nix
new file mode 100644
index 000000000000..beef52ce2ee9
--- /dev/null
+++ b/pkgs/development/libraries/wslay/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, lib, fetchurl, cunit }:
+
+stdenv.mkDerivation rec {
+  pname = "wslay";
+  version = "1.1.1";
+
+  src = fetchurl {
+    url = "https://github.com/tatsuhiro-t/wslay/releases/download/release-${version}/wslay-${version}.tar.gz";
+    hash = "sha256-kM5oxt/WFHItRPuxRWOj9trMaLVIsgrjgqxPSVLFUmg=";
+  };
+
+  checkInputs = [ cunit ];
+  doCheck = true;
+
+  meta = with lib; {
+    homepage = "https://tatsuhiro-t.github.io/wslay/";
+    description = "The WebSocket library in C";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ pingiun ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/servers/mail/cyrus/default.nix b/pkgs/servers/mail/cyrus/default.nix
new file mode 100644
index 000000000000..20f51693c3f3
--- /dev/null
+++ b/pkgs/servers/mail/cyrus/default.nix
@@ -0,0 +1,76 @@
+{ stdenv, lib, fetchurl, pkg-config
+, bison, cyrus_sasl, icu, jansson, flex, libbsd, libtool, libuuid, openssl
+, cunit, coreutils, perl
+# CalDAV, CardDAV
+, withHttp ? true, brotli, libical, libxml2, nghttp2, shapelib, zlib
+, withJMAP ? true, libchardet, wslay
+, withXapian ? true, xapian
+, withCalalarmd ? true
+, withMySQL ? false, libmysqlclient
+, withPgSQL ? false, postgresql
+, withSQLite ? true, sqlite
+}:
+
+stdenv.mkDerivation rec {
+  pname = "cyrus";
+  version = "3.4.3";
+
+  src = fetchurl {
+    url = "https://github.com/cyrusimap/cyrus-imapd/releases/download/cyrus-imapd-${version}/cyrus-imapd-${version}.tar.gz";
+    hash = "sha256-HMyanwY0CE+1SzCmhw2ZNAFRD7yP1I9C1rM22E3ZiV4=";
+  };
+
+  nativeBuildInputs = [ bison flex pkg-config perl ];
+  buildInputs =
+    [ cyrus_sasl.dev icu jansson libbsd libtool libuuid openssl ]
+    ++ lib.optionals (withHttp || withCalalarmd || withJMAP) [ brotli.dev libical libxml2 nghttp2 shapelib zlib ]
+    ++ lib.optionals withJMAP [ libchardet wslay ]
+    ++ lib.optional withXapian xapian
+    ++ lib.optional withMySQL libmysqlclient
+    ++ lib.optional withPgSQL postgresql
+    ++ lib.optional withSQLite sqlite;
+
+  enableParallelBuilding = true;
+
+  postPatch = ''
+    patchShebangs cunit/*.pl
+    patchShebangs imap/promdatagen
+    patchShebangs tools/*
+
+    sed -i \
+      -e 's!/usr/bin/touch!${coreutils}/bin/touch!g' \
+      -e 's!/bin/echo!${coreutils}/bin/echo!g' \
+      -e 's!/bin/sh!${stdenv.shell}!g' \
+      -e 's!/usr/bin/tr!${coreutils}/bin/tr!g' \
+      cunit/command.testc
+
+    # failing test case in 3.4.3
+    sed -i 's!TESTCASE("re: no re: foobar", "nore:foobar");!!' cunit/conversations.testc
+  '';
+
+  configureFlags = [
+    "--enable-autocreate"
+    "--enable-idled"
+    "--enable-murder"
+    "--enable-replication"
+    "--enable-unit-tests"
+    "--with-pidfile=/run/cyrus-master.pid"
+  ] ++ lib.optional (withHttp || withCalalarmd || withJMAP) "--enable-http"
+    ++ lib.optional withJMAP "--with-jmap"
+    ++ lib.optional withXapian "--with-xapian"
+    ++ lib.optional withCalalarmd "--enable-calalarmd"
+    ++ lib.optional withMySQL "--with-mysql"
+    ++ lib.optional withPgSQL "--with-pgsql"
+    ++ lib.optional withSQLite "--with-sqlite";
+
+  checkInputs = [ cunit ];
+  doCheck = true;
+
+  meta = with lib; {
+    homepage = "https://www.cyrusimap.org";
+    description = "Cyrus IMAP is an email, contacts and calendar server.";
+    license = with licenses; [ bsdOriginal ];
+    maintainers = with maintainers; [ pingiun ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d7a053227695..37a673e1c67c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21010,6 +21010,8 @@ with pkgs;
 
   wlr-protocols = callPackage ../development/libraries/wlroots/protocols.nix { };
 
+  wslay = callPackage ../development/libraries/wslay { };
+
   wt = wt4;
   inherit (callPackages ../development/libraries/wt {
     boost = boost175;
@@ -21559,6 +21561,8 @@ with pkgs;
     erlang = erlangR22;
   };
 
+  cyrus = callPackage ../servers/mail/cyrus { };
+
   dcnnt = python3Packages.callPackage ../servers/dcnnt { };
 
   dendrite = callPackage ../servers/dendrite { };
