From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uboot: 2022.01 -> 2022.04
Date: Wed, 27 Apr 2022 04:02:33 +0000
Message-ID: <170564.patch.a389403fc4a8@nixpkgs.nixlore.dev>
In-Reply-To: <170564@nixpkgs.nixlore.dev>
References: <170564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170564/commits/a389403fc4a8e91f4bf93ba18891653195b2e914
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/uboot/default.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index d6e5e8a7bcb0..dc00f3b546b3 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -7,6 +7,9 @@
 , bison
 , dtc
 , flex
+, gnutls
+, libuuid
+, ncurses
 , openssl
 , swig
 , meson-tools
@@ -20,10 +23,10 @@
 }:
 
 let
-  defaultVersion = "2022.01";
+  defaultVersion = "2022.04";
   defaultSrc = fetchurl {
     url = "ftp://ftp.denx.de/pub/u-boot/u-boot-${defaultVersion}.tar.bz2";
-    hash = "sha256-gbRUMifbIowD+KG/XdvIE7C7j2VVzkYGTvchpvxoBBM=";
+    hash = "sha256-aOBlQTkmd44nbsOr0ouzL6gquqSmiY1XDB9I+9sIvNA=";
   };
   buildUBoot = {
     version ? null
@@ -71,6 +74,12 @@ let
     ];
     depsBuildBuild = [ buildPackages.stdenv.cc ];
 
+    buildInputs = [
+      ncurses # tools/kwboot
+      libuuid # tools/mkeficapsule
+      gnutls # tools/mkeficapsule
+    ];
+
     hardeningDisable = [ "all" ];
 
     enableParallelBuilding = true;
