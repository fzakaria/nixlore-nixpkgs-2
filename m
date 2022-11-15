From: =?utf-8?q?Karel_Ko=C4=8D=C3=AD?= <cynerd@email.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glib: fix missing xsltproc when cross compiling
Date: Tue, 15 Nov 2022 09:03:00 +0000
Message-ID: <201300.patch.05269482f112@nixpkgs.nixlore.dev>
In-Reply-To: <201300@nixpkgs.nixlore.dev>
References: <201300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201300/commits/05269482f112a001d5cbd26d09dc12750c66ee34
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit 0b5be61ca10651c60fb762e4332d9725a5cc4624 made these
dependencies available only when building documentation but they are
required for manual pages as well.
---
 pkgs/development/libraries/glib/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
index b38ba682a76b..1bb2d5e65bc7 100644
--- a/pkgs/development/libraries/glib/default.nix
+++ b/pkgs/development/libraries/glib/default.nix
@@ -134,12 +134,12 @@ stdenv.mkDerivation (finalAttrs: {
     perl
     python3
     gettext
-  ] ++ lib.optionals buildDocs [
-    gtk-doc
     docbook_xsl
     docbook_xml_dtd_45
-    libxml2
     libxslt
+  ] ++ lib.optionals buildDocs [
+    gtk-doc
+    libxml2
   ];
 
   propagatedBuildInputs = [ zlib libffi gettext libiconv ];
