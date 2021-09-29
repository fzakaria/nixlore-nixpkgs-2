From: "Ivan Timokhin" <nixpkgs@ivan.timokhin.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] chromedriver: add dbus to libraries
Date: Wed, 29 Sep 2021 05:54:03 +0000
Message-ID: <139838.patch.ff5b5a75c373@nixpkgs.nixlore.dev>
In-Reply-To: <139838@nixpkgs.nixlore.dev>
References: <139838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139838/commits/ff5b5a75c3730e21202f71fdaf51947483f01670
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is apparently required since version 94.

Fixes issue #139547

(cherry picked from commit 433b2bc44487c90c33cb58d87434a287e6d43b15)
---
 pkgs/development/tools/selenium/chromedriver/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/selenium/chromedriver/default.nix b/pkgs/development/tools/selenium/chromedriver/default.nix
index d777d788aec6..20a152b6afc8 100644
--- a/pkgs/development/tools/selenium/chromedriver/default.nix
+++ b/pkgs/development/tools/selenium/chromedriver/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchurl, unzip, makeWrapper
 , cairo, fontconfig, freetype, gdk-pixbuf, glib
 , glibc, gtk2, libX11, nspr, nss, pango, gconf
-, libxcb, libXi, libXrender, libXext
+, libxcb, libXi, libXrender, libXext, dbus
 }:
 
 let
@@ -27,6 +27,7 @@ let
     gdk-pixbuf glib gtk2 gconf
     libX11 nspr nss pango libXrender
     gconf libxcb libXext libXi
+    dbus
   ];
 
 in stdenv.mkDerivation rec {
