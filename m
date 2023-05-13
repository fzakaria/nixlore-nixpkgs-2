From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gmime3: 3.2.12 -> 3.2.13
Date: Sat, 13 May 2023 04:10:33 +0000
Message-ID: <231595.patch.afeb72e05acb@nixpkgs.nixlore.dev>
In-Reply-To: <231595@nixpkgs.nixlore.dev>
References: <231595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231595/commits/afeb72e05acb75a7364b94042585c6b142a11859
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gmime/3.nix | 33 ++++++++++++++++++++++----
 1 file changed, 28 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/gmime/3.nix b/pkgs/development/libraries/gmime/3.nix
index e5a70f234872..2dc82e5c5aa0 100644
--- a/pkgs/development/libraries/gmime/3.nix
+++ b/pkgs/development/libraries/gmime/3.nix
@@ -1,15 +1,38 @@
-{ lib, stdenv, fetchurl, pkg-config, glib, zlib, gnupg, gpgme, libidn2, libunistring, gobject-introspection
-, vala }:
+{ lib
+, stdenv
+, fetchurl
+, fetchpatch
+, pkg-config
+, glib
+, zlib
+, gnupg
+, gpgme
+, libidn2
+, libunistring
+, gobject-introspection
+, vala
+}:
 
 stdenv.mkDerivation rec {
-  version = "3.2.12";
+  version = "3.2.13";
   pname = "gmime";
 
-  src = fetchurl { # https://github.com/jstedfast/gmime/releases
+  src = fetchurl {
+    # https://github.com/jstedfast/gmime/releases
     url = "https://github.com/jstedfast/gmime/releases/download/${version}/gmime-${version}.tar.xz";
-    sha256 = "sha256-OPm3aBgjQsSExBIobbjVgRaX/4FiQ3wFea3w0G4icFs=";
+    hash = "sha256-LhClTUgh2vixbAGa1dVn4PuOdm+P/l/sPUxqNzc9ZAY=";
   };
 
+  # remove with version 3.2.14 or later
+  patches = [
+    # https://github.com/jstedfast/gmime/issues/133
+    (fetchpatch {
+      url = "https://github.com/jstedfast/gmime/commit/1a33a55baafc73b0a6d7f83cf4c30ad9e169669f.patch";
+      hash = "sha256-1sDVoXkNpT+UBBnQt66lCQqd+wk1asO8q29GFwJU1Cs=";
+      name = "fix_for_issue_133.patch";
+    })
+  ];
+
   outputs = [ "out" "dev" ];
 
   nativeBuildInputs = [ pkg-config gobject-introspection vala ];
