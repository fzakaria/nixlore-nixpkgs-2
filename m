From: "Bryan A. S" <bryanasdev000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mongodb: refactor for new releases
Date: Tue, 16 Nov 2021 23:33:37 +0000
Message-ID: <146324.patch.07841405b869@nixpkgs.nixlore.dev>
In-Reply-To: <146324@nixpkgs.nixlore.dev>
References: <146324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146324/commits/07841405b869417d172e1abd80e8c2ee81136bb4
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/mongodb/mongodb.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nosql/mongodb/mongodb.nix b/pkgs/servers/nosql/mongodb/mongodb.nix
index 7c66d348ffb0..79c85faa7cd4 100644
--- a/pkgs/servers/nosql/mongodb/mongodb.nix
+++ b/pkgs/servers/nosql/mongodb/mongodb.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, sconsPackages, boost, gperftools, pcre-cpp, snappy, zlib, libyamlcpp
+{ xz, lib, stdenv, fetchurl, sconsPackages, boost, gperftools, pcre-cpp, snappy, zlib, libyamlcpp
 , sasl, openssl, libpcap, curl, Security, CoreFoundation, cctools }:
 
 # Note:
@@ -46,6 +46,7 @@ in stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ variants.scons ];
   buildInputs = [
+    xz
     boost
     curl
     gperftools
@@ -59,6 +60,8 @@ in stdenv.mkDerivation rec {
     zlib
   ] ++ lib.optionals stdenv.isDarwin [ Security CoreFoundation cctools ];
 
+  makeFlags = [ "PREFIX=$(out)" ];
+  dontAddPrefix = true;
   # MongoDB keeps track of its build parameters, which tricks nix into
   # keeping dependencies to build inputs in the final output.
   # We remove the build flags from buildInfo data.
@@ -119,7 +122,7 @@ in stdenv.mkDerivation rec {
     runHook postInstallCheck
   '';
 
-  prefixKey = "--prefix=";
+  #prefixKey = "--prefix=";
 
   enableParallelBuilding = true;
 
