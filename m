From: "Steven Keuchel" <steven.keuchel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glib: always include docbook_xsl and libxslt in nativeBuildInputs
Date: Sat, 03 Dec 2022 21:04:31 +0000
Message-ID: <204354.patch.31b67ea22673@nixpkgs.nixlore.dev>
In-Reply-To: <204354@nixpkgs.nixlore.dev>
References: <204354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204354/commits/31b67ea2267369a7fbc2e4a0edb311d8d3e7fcb7
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes static and cross compilation of glib. The two packages
are needed for the build to success, even when not building the docs.
---
 pkgs/development/libraries/glib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
index 2e06967dc8bc..d8de76154b20 100644
--- a/pkgs/development/libraries/glib/default.nix
+++ b/pkgs/development/libraries/glib/default.nix
@@ -165,12 +165,12 @@ stdenv.mkDerivation (finalAttrs: {
     perl
     python3
     gettext
+    docbook_xsl
+    libxslt
   ] ++ lib.optionals buildDocs [
     gtk-doc
-    docbook_xsl
     docbook_xml_dtd_45
     libxml2
-    libxslt
   ];
 
   propagatedBuildInputs = [ zlib libffi gettext libiconv ];
