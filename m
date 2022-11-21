From: "squalus" <squalus@squalus.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glib: fix cross compile
Date: Mon, 21 Nov 2022 22:33:23 +0000
Message-ID: <202257.patch.82b95c2bc363@nixpkgs.nixlore.dev>
In-Reply-To: <202257@nixpkgs.nixlore.dev>
References: <202257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202257/commits/82b95c2bc363e8ebb9bd410ec37a6674767660ec
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made libxslt an unconditional input. It's used for building man pages,
which are enabled on cross builds.

(cherry picked from commit e9c35f11c2f90d80ad33854525f5a16c8d3f8cfc)
---
 pkgs/development/libraries/glib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
index 9fc05f5f8754..4f4b6b6dd3a6 100644
--- a/pkgs/development/libraries/glib/default.nix
+++ b/pkgs/development/libraries/glib/default.nix
@@ -152,12 +152,12 @@ stdenv.mkDerivation (finalAttrs: {
     perl
     python3
     gettext
+    libxslt
+    docbook_xsl
   ] ++ lib.optionals buildDocs [
     gtk-doc
-    docbook_xsl
     docbook_xml_dtd_45
     libxml2
-    libxslt
   ];
 
   propagatedBuildInputs = [ zlib libffi gettext libiconv ];
