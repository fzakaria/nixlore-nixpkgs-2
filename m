From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] megatools: fmt
Date: Tue, 24 May 2022 00:27:08 +0000
Message-ID: <174213.patch.e8fd232f42c8@nixpkgs.nixlore.dev>
In-Reply-To: <174213@nixpkgs.nixlore.dev>
References: <174213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174213/commits/e8fd232f42c8aab7d87619000595a43837b3cbc1
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/megatools/default.nix | 36 +++++++++++++++++----
 1 file changed, 30 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/networking/megatools/default.nix b/pkgs/tools/networking/megatools/default.nix
index ac37e93c7360..1e6227359755 100644
--- a/pkgs/tools/networking/megatools/default.nix
+++ b/pkgs/tools/networking/megatools/default.nix
@@ -1,5 +1,19 @@
-{ lib, stdenv, fetchgit, autoreconfHook, pkg-config, glib, fuse, curl, glib-networking
-, asciidoc, libxml2, docbook_xsl, docbook_xml_dtd_45, libxslt, wrapGAppsNoGuiHook }:
+{ lib
+, stdenv
+, fetchgit
+, autoreconfHook
+, pkg-config
+, glib
+, fuse
+, curl
+, glib-networking
+, asciidoc
+, libxml2
+, docbook_xsl
+, docbook_xml_dtd_45
+, libxslt
+, wrapGAppsNoGuiHook
+}:
 
 stdenv.mkDerivation rec {
   pname = "megatools";
@@ -12,11 +26,21 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    autoreconfHook pkg-config wrapGAppsNoGuiHook asciidoc libxml2
-    docbook_xsl docbook_xml_dtd_45 libxslt
+    asciidoc
+    autoreconfHook
+    docbook_xml_dtd_45
+    docbook_xsl
+    libxml2
+    libxslt
+    pkg-config
+    wrapGAppsNoGuiHook
   ];
-  buildInputs = [ glib glib-networking curl ]
-  ++ lib.optionals stdenv.isLinux [ fuse ];
+
+  buildInputs = [
+    curl
+    glib
+    glib-networking
+  ] ++ lib.optionals stdenv.isLinux [ fuse ];
 
   enableParallelBuilding = true;
 
