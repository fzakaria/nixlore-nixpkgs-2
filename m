From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dovecot: enable tests in ugly fashion
Date: Wed, 23 Jun 2021 18:42:45 +0000
Message-ID: <127943.patch.f5dd8f66cb98@nixpkgs.nixlore.dev>
In-Reply-To: <127943@nixpkgs.nixlore.dev>
References: <127943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127943/commits/f5dd8f66cb986de15c4b9e1cb3db7194eb3f7304
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is not how i would want to do it in master, but there's added
usefulness in adding this here & now given we're about to add
significant patches
---
 pkgs/servers/mail/dovecot/default.nix | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/mail/dovecot/default.nix b/pkgs/servers/mail/dovecot/default.nix
index adfd2c778066..a1351e53df41 100644
--- a/pkgs/servers/mail/dovecot/default.nix
+++ b/pkgs/servers/mail/dovecot/default.nix
@@ -1,5 +1,5 @@
 { stdenv, lib, fetchurl, perl, pkgconfig, systemd, openssl
-, bzip2, zlib, lz4, inotify-tools, pam, libcap
+, bzip2, zlib, lz4, inotify-tools, pam, libcap, coreutils
 , clucene_core_2, icu, openldap, libsodium, libstemmer, cyrus_sasl
 , nixosTests
 # Auth modules
@@ -25,6 +25,20 @@ stdenv.mkDerivation rec {
     sha256 = "1i7ijss79a23v7b6lycfzaa8r5rh01k0h0b9h0j4a6n11sw7by53";
   };
 
+  postPatch = ''
+    substituteInPlace src/lib-program-client/test-program-client-local.c \
+      --replace '"/bin/sh"' '"${stdenv.shell}"' \
+      --replace '"/bin/' '"${coreutils}/bin/' \
+      --replace 'head ' '${coreutils}/bin/head ' \
+      --replace 'sleep ' '${coreutils}/bin/sleep ' \
+      --replace ' cat' ' ${coreutils}/bin/cat'
+    patchShebangs src/lib-smtp/test-bin/*.sh
+    substituteInPlace src/lib-smtp/test-bin/sendmail-exit-1.sh \
+      --replace 'cat' ' ${coreutils}/bin/cat'
+    substituteInPlace src/lib-smtp/test-bin/sendmail-success.sh \
+      --replace 'cat' ' ${coreutils}/bin/cat'
+  '';
+
   enableParallelBuilding = true;
 
   preConfigure = ''
@@ -81,6 +95,9 @@ stdenv.mkDerivation rec {
     ++ lib.optional withPgSQL "--with-pgsql"
     ++ lib.optional withSQLite "--with-sqlite";
 
+  doCheck = !stdenv.isDarwin;
+  checkInputs = [ coreutils ];
+
   meta = {
     homepage = "https://dovecot.org/";
     description = "Open source IMAP and POP3 email server written with security primarily in mind";
