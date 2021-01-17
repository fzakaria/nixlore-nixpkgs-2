From: =?utf-8?q?Milan_P=C3=A4ssler?= <milan@petabyte.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _389-ds-base: 1.3.9.1 -> 1.4.4.13
Date: Sun, 17 Jan 2021 12:12:03 +0000
Message-ID: <109623.patch.c2048a238cc8@nixpkgs.nixlore.dev>
In-Reply-To: <109623@nixpkgs.nixlore.dev>
References: <109623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109623/commits/c2048a238cc8a0e9b512446641fa9ad0857acded
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/ldap/389/default.nix | 84 +++++++++++++++++++++++++------
 pkgs/top-level/all-packages.nix   |  1 +
 2 files changed, 70 insertions(+), 15 deletions(-)

diff --git a/pkgs/servers/ldap/389/default.nix b/pkgs/servers/ldap/389/default.nix
index bfa372ed0692..c6bb7ec93f48 100644
--- a/pkgs/servers/ldap/389/default.nix
+++ b/pkgs/servers/ldap/389/default.nix
@@ -1,30 +1,83 @@
-{ lib, stdenv, fetchurl, fetchpatch, autoreconfHook, pkg-config, doxygen, perl, pam, nspr, nss, openldap
-, db, cyrus_sasl, svrcore, icu, net-snmp, kerberos, pcre, perlPackages, libevent, openssl, python
+{ lib
+, stdenv
+, fetchFromGitHub
+, fetchpatch
+, autoreconfHook
+, pkg-config
+, doxygen
+, perl
+, pam
+, nspr
+, nss
+, openldap
+, db
+, cyrus_sasl
+, svrcore
+, icu
+, net-snmp
+, kerberos
+, pcre
+, perlPackages
+, libevent
+, openssl
+, python
+, cracklib
+, rsync
 }:
 
 stdenv.mkDerivation rec {
   pname = "389-ds-base";
-  version = "1.3.9.1";
+  version = "1.4.4.13";
 
-  src = fetchurl {
-    url = "https://releases.pagure.org/${pname}/${pname}-${version}.tar.bz2";
-    sha256 = "141iv1phgk1lw74sfjj3v7wy6qs0q56lvclwv2p0hqn1wg8ic4q6";
+  src = fetchFromGitHub {
+    owner = "389ds";
+    repo = pname;
+    rev = "${pname}-${version}";
+    sha256 = "1zasnw5idjyd6in22bfdz20cyiqnwx0lss8shf53aib92jxm1504";
   };
 
-  nativeBuildInputs = [ autoreconfHook pkg-config doxygen ];
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    doxygen
+    rsync
+  ];
+
   buildInputs = [
-    perl pam nspr nss openldap db cyrus_sasl svrcore icu
-    net-snmp kerberos pcre libevent openssl python
-  ] ++ (with perlPackages; [ MozillaLdap NetAddrIP DBFile ]);
+    perl
+    pam
+    nspr
+    nss
+    openldap
+    db
+    cyrus_sasl
+    svrcore
+    icu
+    net-snmp
+    kerberos
+    pcre
+    libevent
+    openssl
+    python
+    cracklib
+  ] ++ (with perlPackages; [
+    MozillaLdap
+    NetAddrIP
+    DBFile
+  ]);
 
   patches = [
+    # This reverts a commit that adds support for the gost-yescrypt password hashing algorithm,
+    # since it requires a glibc with patches for blowfish/bcrypt support to build
     (fetchpatch {
-      name = "389-ds-nss.patch";
-      url = "https://aur.archlinux.org/cgit/aur.git/plain/nss.patch?h=389-ds-base&id=b80ed52cc65ff9b1d72f8ebc54dbd462b12f6be9";
-      sha256 = "07z7jl9z4gzhk3k6qyfn558xl76js8041llyr5n99h20ckkbwagk";
+      url = "https://github.com/389ds/389-ds-base/commit/bf46ccec94da41616b7fa1bd5ac39c970b367846.patch";
+      revert = true;
+      sha256 = "16i91gvlj0cxz520bbfl45pr0rvgdh6mz2rw62pr688q7id9gs4g";
     })
   ];
+
   postPatch = ''
+    patchShebangs .
     substituteInPlace Makefile.am \
       --replace 's,@perlpath\@,$(perldir),g' 's,@perlpath\@,$(perldir) $(PERLPATH),g'
   '';
@@ -49,6 +102,9 @@ stdenv.mkDerivation rec {
     "--with-netsnmp=yes"
     "--with-netsnmp-inc=${lib.getDev net-snmp}/include"
     "--with-netsnmp-lib=${lib.getLib net-snmp}/lib"
+    "--with-journald"
+    "--enable-autobind"
+    "--enable-perl"
   ];
 
   enableParallelBuilding = true;
@@ -58,8 +114,6 @@ stdenv.mkDerivation rec {
     "localstatedir=${placeholder "TMPDIR"}"
   ];
 
-  passthru.version = version;
-
   meta = with lib; {
     homepage = "https://www.port389.org/";
     description = "Enterprise-class Open Source LDAP server for Linux";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 13fd57da55a3..e6b43a6b6aa1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17851,6 +17851,7 @@ in
 
   _389-ds-base = callPackage ../servers/ldap/389 {
     kerberos = libkrb5;
+    python = python3;
   };
 
   adguardhome = callPackage ../servers/adguardhome {};
