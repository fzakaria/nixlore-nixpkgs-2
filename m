From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/48] libtirpc: apply patch for CVE-2021-46828
Date: Fri, 19 Aug 2022 21:49:20 +0000
Message-ID: <187517.patch.a3048d29cd57@nixpkgs.nixlore.dev>
In-Reply-To: <187517@nixpkgs.nixlore.dev>
References: <187517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187517/commits/a3048d29cd575959409c2640e3ad9b83f26ced32
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nvd.nist.gov/vuln/detail/CVE-2021-46828
---
 pkgs/development/libraries/ti-rpc/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/ti-rpc/default.nix b/pkgs/development/libraries/ti-rpc/default.nix
index 044c09a5bc48..55ec259248ab 100644
--- a/pkgs/development/libraries/ti-rpc/default.nix
+++ b/pkgs/development/libraries/ti-rpc/default.nix
@@ -1,4 +1,4 @@
-{ fetchurl, lib, stdenv, autoreconfHook, libkrb5 }:
+{ fetchurl, lib, stdenv, autoreconfHook, libkrb5, fetchpatch }:
 
 stdenv.mkDerivation rec {
   pname = "libtirpc";
@@ -12,6 +12,16 @@ stdenv.mkDerivation rec {
 
   outputs = [ "out" "dev" ];
 
+  patches = [
+    # https://nvd.nist.gov/vuln/detail/CVE-2021-46828
+    (fetchpatch {
+      name = "CVE-2021-46828.patch";
+      url = "https://git.linux-nfs.org/?p=steved/libtirpc.git;a=patch;h=86529758570cef4c73fb9b9c4104fdc510f701ed";
+      sha256 = "sha256-7dOICbAGq1NMl0zV/RdzXkxrcE5NRDylfyiadwIIMtM=";
+      excludes = [ "INSTALL" ];
+    })
+  ];
+
   postPatch = ''
     sed '1i#include <stdint.h>' -i src/xdr_sizeof.c
   '';
