From: "Florian Engel" <florianengel39@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Work in progress
Date: Sun, 25 Apr 2021 12:35:14 +0000
Message-ID: <120594.patch.6272d9d6bc65@nixpkgs.nixlore.dev>
In-Reply-To: <120594@nixpkgs.nixlore.dev>
References: <120594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120594/commits/6272d9d6bc65afec1d8ff415cae1dbaa8b2fe717
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/monetdb/default.nix | 19 +++++++++--
 pkgs/top-level/perl-packages.nix     | 47 ++++++++++++++++++++++++++++
 2 files changed, 63 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/monetdb/default.nix b/pkgs/servers/sql/monetdb/default.nix
index 0cf704d5f2a9..e4f6e54bca91 100644
--- a/pkgs/servers/sql/monetdb/default.nix
+++ b/pkgs/servers/sql/monetdb/default.nix
@@ -1,14 +1,18 @@
 { lib, stdenv, fetchurl, cmake, python3
 , bison, openssl, readline, bzip2
+, perl
 }:
 
-stdenv.mkDerivation rec {
+let
+  perlWithDBI = perl.withPackages (p: [ p.DBDMonetdb ]);
+
+in stdenv.mkDerivation rec {
   pname = "monetdb";
-  version = "11.39.13";
+  version = "11.39.15";
 
   src = fetchurl {
     url = "https://dev.monetdb.org/downloads/sources/archive/MonetDB-${version}.tar.bz2";
-    sha256 = "sha256-e30Vykwk6U83/0pS3OWPJ2Oq2SAtNc1S6c1ZO42k39c=";
+    sha256 = "0g8xw6mxm9dhd0yjwln0f0rs59yhs8zr34hppv5g91n371ghn693";
   };
 
   postPatch = ''
@@ -17,6 +21,15 @@ stdenv.mkDerivation rec {
       'set(LINUX_DISTRO "nixos")'
   '';
 
+  postFixup = ''
+    substituteInPlace "$out/bin/malsample.pl" --replace \
+      '#!/usr/bin/env perl' \
+      '#!${perlWithDBI}/bin/perl'
+    substituteInPlace "$out/bin/sqlsample.pl" --replace \
+      '#!/usr/bin/env perl' \
+      '#!${perlWithDBI}/bin/perl'
+  '';
+
   nativeBuildInputs = [ cmake python3 ];
   buildInputs = [ bison openssl readline bzip2 ];
 
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index a31235466076..e64427232af7 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -5662,6 +5662,22 @@ let
     };
   };
 
+  DBDMonetdb = buildPerlPackage {
+    pname = "DBD-Monetdb";
+    version = "0.09";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/S/SG/SGOELDNER/DBD-monetdb-0.09.tar.gz";
+      sha256 = "18dah5nicb24c79bx8vdvkxk9fhcn383valdhh2zqvfzkj687723";
+    };
+    buildInputs = [ MonetdbCLI ];
+    propagatedBuildInputs = [ DBI ];
+    meta = {
+      homepage = "http://monetdb.cwi.nl";
+      description = "MonetDB Driver for DBI";
+      maintainers = [ maintainers.StillerHarpo ];
+    };
+  };
+
   DBDmysql = buildPerlPackage {
     pname = "DBD-mysql";
     version = "4.050";
@@ -13804,6 +13820,37 @@ let
     };
   };
 
+  MonetdbCLI = buildPerlPackage {
+    pname = "Monetdb-CLI";
+    version = "0.03";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/S/SG/SGOELDNER/MonetDB-CLI-0.03.tar.gz";
+      sha256 = "1yvb644pbwdcv3a16gcrr8i3lkd818w1gsrvxjcvpxnmms7ly12k";
+    };
+    buildInputs = [ MonetdbMapiPP ];
+    meta = {
+      homepage = "http://monetdb.cwi.nl";
+      description = "MonetDB Call Level Interface";
+      maintainers = [ maintainers.StillerHarpo ];
+    };
+  };
+
+  MonetdbMapiPP = buildPerlPackage {
+    pname = "Monetdb-MapiPP";
+    version = "0.03";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/S/SG/SGOELDNER/MonetDB-CLI-MapiPP-0.03.tar.gz";
+      sha256 = "1h82zbz04nc2fb1bv62a22pbpgg7qalwiyg8vbq5frlwlycz5ihl";
+    };
+    buildInputs = [ IOSocketInet6 ];
+    meta = {
+      homepage = "http://monetdb.cwi.nl";
+      description = " MonetDB::CLI implementation, using the Mapi protocol";
+      maintainers = [ maintainers.StillerHarpo ];
+    };
+  };
+
+
   MonitoringPlugin = buildPerlPackage {
     pname = "Monitoring-Plugin";
     version = "0.40";
