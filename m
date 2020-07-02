From: "Fabian Hauser" <fabian@fh2.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] owncloud-client: add libsecret dependency
Date: Thu, 02 Jul 2020 13:26:13 +0000
Message-ID: <92046.patch.4f276b8b3c95@nixpkgs.nixlore.dev>
In-Reply-To: <92046@nixpkgs.nixlore.dev>
References: <92046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92046/commits/4f276b8b3c956b9a1cffa281c36e277791f88c8c
X-GitHub-Login: fabianhauser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The libsecret dependency is required to access secrets from the gnome keychain.
---
 pkgs/applications/networking/owncloud-client/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/owncloud-client/default.nix b/pkgs/applications/networking/owncloud-client/default.nix
index 3fc9fedc4138..a487da6f5ad7 100644
--- a/pkgs/applications/networking/owncloud-client/default.nix
+++ b/pkgs/applications/networking/owncloud-client/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, mkDerivation, cmake, pkgconfig, qtbase, qtkeychain, sqlite }:
+{ lib, stdenv, fetchurl, mkDerivation, cmake, pkgconfig, qtbase, qtkeychain, sqlite, libsecret }:
 
 mkDerivation rec {
   pname = "owncloud-client";
@@ -12,6 +12,10 @@ mkDerivation rec {
   nativeBuildInputs = [ pkgconfig cmake ];
   buildInputs = [ qtbase qtkeychain sqlite ];
 
+  qtWrapperArgs = [
+    "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libsecret ]}"
+  ];
+
   cmakeFlags = [
     "-UCMAKE_INSTALL_LIBDIR"
     "-DNO_SHIBBOLETH=1"
