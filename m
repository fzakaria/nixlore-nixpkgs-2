From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libgcc: downgrade to 11.2.0 on x86_64-darwin
Date: Fri, 06 May 2022 09:26:37 +0000
Message-ID: <171790.patch.d45ec3b2302a@nixpkgs.nixlore.dev>
In-Reply-To: <171790@nixpkgs.nixlore.dev>
References: <171790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171790/commits/d45ec3b2302a963f6757de8c7040d94ec7e21770
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/175546330
---
 .../libraries/gcc/libgcc/default.nix            | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/gcc/libgcc/default.nix b/pkgs/development/libraries/gcc/libgcc/default.nix
index 094bb7e7a1d3..68cc54b0ee2c 100644
--- a/pkgs/development/libraries/gcc/libgcc/default.nix
+++ b/pkgs/development/libraries/gcc/libgcc/default.nix
@@ -1,11 +1,22 @@
-{ lib, stdenvNoLibs, buildPackages
+{ lib, fetchurl, stdenvNoLibs, buildPackages
 , gcc, glibc
 , libiberty
 }:
 
-stdenvNoLibs.mkDerivation rec {
+with
+  # Avoid issues on x86_64-darwin, and on aarch64-darwin it's 11.2.0 anyway.
+  if stdenvNoLibs.isDarwin then rec {
+    version = "11.2.0";
+    src = fetchurl {
+      url = "mirror://gcc/releases/gcc-${version}/gcc-${version}.tar.xz";
+      sha256 = "sha256-0I7cU2tUw3KhAQ/2YZ3SdMDxYDqkkhK6IPeqLNo2+os=";
+    };
+  } else {
+    inherit (gcc.cc) src version;
+  };
+stdenvNoLibs.mkDerivation {
   pname = "libgcc";
-  inherit (gcc.cc) src version;
+  inherit src version;
 
   outputs = [ "out" "dev" ];
 
