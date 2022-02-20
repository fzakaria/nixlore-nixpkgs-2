From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] librest: propagate dependencies listed in Required
Date: Sun, 20 Feb 2022 19:53:43 +0000
Message-ID: <161101.patch.3d1a53e4a4e3@nixpkgs.nixlore.dev>
In-Reply-To: <161101@nixpkgs.nixlore.dev>
References: <161101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161101/commits/3d1a53e4a4e33a02be134daf81b4b4b0447fef13
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are listed in the pkg-config file so we need to propagate them for them to be found.

Also split outputs to avoid dev outputs of propagated dependencies in the closure.
---
 pkgs/development/libraries/librest/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/librest/default.nix b/pkgs/development/libraries/librest/default.nix
index 0c885f0764b5..292558e45947 100644
--- a/pkgs/development/libraries/librest/default.nix
+++ b/pkgs/development/libraries/librest/default.nix
@@ -4,6 +4,7 @@
 , pkg-config
 , glib
 , libsoup
+, libxml2
 , gobject-introspection
 , gnome
 }:
@@ -12,6 +13,8 @@ stdenv.mkDerivation rec {
   pname = "rest";
   version = "0.8.1";
 
+  outputs = [ "out" "dev" ];
+
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
     sha256 = "0513aad38e5d3cedd4ae3c551634e3be1b9baaa79775e53b2dba9456f15b01c9";
@@ -22,9 +25,10 @@ stdenv.mkDerivation rec {
     gobject-introspection
   ];
 
-  buildInputs = [
+  propagatedBuildInputs = [
     glib
     libsoup
+    libxml2
   ];
 
   configureFlags = [
