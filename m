From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/20] libinfinity: remove unnecessary ? null from inputs
Date: Sun, 27 Nov 2022 21:24:05 +0000
Message-ID: <203342.patch.31e3e7d00e7e@nixpkgs.nixlore.dev>
In-Reply-To: <203342@nixpkgs.nixlore.dev>
References: <203342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203342/commits/31e3e7d00e7e2a6b31f8bfe795c7c1a59f294321
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libinfinity/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/libinfinity/default.nix b/pkgs/development/libraries/libinfinity/default.nix
index f9963ce3e636..0cec2a034ebd 100644
--- a/pkgs/development/libraries/libinfinity/default.nix
+++ b/pkgs/development/libraries/libinfinity/default.nix
@@ -2,12 +2,9 @@
 , avahiSupport ? false # build support for Avahi in libinfinity
 , lib, stdenv, fetchurl, pkg-config, glib, libxml2, gnutls, gsasl
 , gobject-introspection
-, gtk3 ? null, gtk-doc, docbook_xsl, docbook_xml_dtd_412, avahi ? null, libdaemon, libidn, gss
+, gtk3, gtk-doc, docbook_xsl, docbook_xml_dtd_412, avahi, libdaemon, libidn, gss
 , libintl }:
 
-assert avahiSupport -> avahi != null;
-assert gtkWidgets -> gtk3 != null;
-
 let
   self = stdenv.mkDerivation rec {
     pname = "libinfinity";
