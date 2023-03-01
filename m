From: "poscat" <poscat@poscat.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresql: enable more features
Date: Wed, 01 Mar 2023 04:22:34 +0000
Message-ID: <218934.patch.442ed278ff5d@nixpkgs.nixlore.dev>
In-Reply-To: <218934@nixpkgs.nixlore.dev>
References: <218934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218934/commits/442ed278ff5da0e6264e376d4a42b97d64d95299
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

features enabled: openldap, pam, llvm
---
 pkgs/servers/sql/postgresql/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
index 38f3dfb96f2a..30d808cb08ff 100644
--- a/pkgs/servers/sql/postgresql/default.nix
+++ b/pkgs/servers/sql/postgresql/default.nix
@@ -4,7 +4,7 @@ let
       # dependencies
       { stdenv, lib, fetchurl, makeWrapper
       , glibc, zlib, readline, openssl, icu, lz4, zstd, systemd, libossp_uuid
-      , pkg-config, libxml2, tzdata, libkrb5
+      , pkg-config, libxml2, tzdata, libkrb5, pam, openldap, llvmPackages_latest
 
       # This is important to obtain a version of `libpq` that does not depend on systemd.
       , enableSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd && !stdenv.hostPlatform.isStatic
@@ -23,6 +23,7 @@ let
     atLeast = lib.versionAtLeast version;
     lz4Enabled = atLeast "14";
     zstdEnabled = atLeast "15";
+    llvmEnabled = atLeast "13";
 
   in stdenv.mkDerivation rec {
     pname = "postgresql";
@@ -44,11 +45,14 @@ let
       openssl
       libxml2
       icu
+      pam
+      openldap
     ]
       ++ lib.optionals lz4Enabled [ lz4 ]
       ++ lib.optionals zstdEnabled [ zstd ]
       ++ lib.optionals enableSystemd [ systemd ]
       ++ lib.optionals gssSupport [ libkrb5 ]
+      ++ lib.optionals llvmEnabled [ llvmPackages_latest.llvm llvmPackages_latest.clang ]
       ++ lib.optionals (!stdenv.isDarwin) [ libossp_uuid ];
 
     nativeBuildInputs = [
@@ -68,17 +72,19 @@ let
     preConfigure = "CC=${stdenv.cc.targetPrefix}cc";
 
     configureFlags = [
+      "--with-pam"
+      "--with-ldap"
       "--with-openssl"
       "--with-libxml"
       "--with-icu"
       "--sysconfdir=/etc"
       "--libdir=$(lib)/lib"
       "--with-system-tzdata=${tzdata}/share/zoneinfo"
-      "--enable-debug"
       (lib.optionalString enableSystemd "--with-systemd")
       (if stdenv.isDarwin then "--with-uuid=e2fs" else "--with-ossp-uuid")
     ] ++ lib.optionals lz4Enabled [ "--with-lz4" ]
       ++ lib.optionals zstdEnabled [ "--with-zstd" ]
+      ++ lib.optionals llvmEnabled [ "--with-llvm" ]
       ++ lib.optionals gssSupport [ "--with-gssapi" ]
       ++ lib.optionals stdenv.hostPlatform.isRiscV [ "--disable-spinlocks" ];
 
