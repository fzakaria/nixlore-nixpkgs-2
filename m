From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] siproxd: 0.8.2 -> 0.8.3
Date: Sun, 29 May 2022 06:49:18 +0000
Message-ID: <175254.patch.62a65320aeda@nixpkgs.nixlore.dev>
In-Reply-To: <175254@nixpkgs.nixlore.dev>
References: <175254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175254/commits/62a65320aedaa9327c261bca6676ba3eb7fcf254
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Among other things fixes build failure against upstream gcc-10:

    ld: accessctl.o:/build/siproxd-0.8.2/src/accessctl.c:37: multiple definition of
      `configuration'; siproxd.o:/build/siproxd-0.8.2/src/siproxd.c:46: first defined here

Changelog: https://github.com/hb9xar/siproxd/blob/master/ChangeLog
---
 pkgs/applications/networking/siproxd/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/siproxd/default.nix b/pkgs/applications/networking/siproxd/default.nix
index 742e6eab8580..1b2d3053d9be 100644
--- a/pkgs/applications/networking/siproxd/default.nix
+++ b/pkgs/applications/networking/siproxd/default.nix
@@ -1,17 +1,17 @@
-{ lib, stdenv, fetchurl, libosip }:
+{ lib, stdenv, fetchurl, libosip, sqlite }:
 
 stdenv.mkDerivation rec {
   pname = "siproxd";
-  version = "0.8.2";
+  version = "0.8.3";
 
   src = fetchurl {
     url = "mirror://sourceforge/siproxd/siproxd-${version}.tar.gz";
-    sha256 = "1l6cyxxhra825jiiw9npa7jrbfgbyfpk4966cqkrw66cn28y8v2j";
+    sha256 = "0dkpl3myxz3gvj2n2qpqrd19dip9il0vf7qybdvn5wgznrmplvcs";
   };
 
   patches = [ ./cheaders.patch ];
 
-  buildInputs = [ libosip ];
+  buildInputs = [ libosip sqlite ];
 
   meta = {
     homepage = "http://siproxd.sourceforge.net/";
