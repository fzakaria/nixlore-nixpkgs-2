From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] megatools: 1.10.3 -> 1.11.0
Date: Tue, 24 May 2022 00:27:09 +0000
Message-ID: <174213.patch.a5ced266d8a3@nixpkgs.nixlore.dev>
In-Reply-To: <174213@nixpkgs.nixlore.dev>
References: <174213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174213/commits/a5ced266d8a36217aee75ba860cdc3d058223c3a
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://megous.com/git/megatools/tree/NEWS?h=1.11.0
---
 pkgs/tools/networking/megatools/default.nix | 31 ++++++++++-----------
 1 file changed, 14 insertions(+), 17 deletions(-)

diff --git a/pkgs/tools/networking/megatools/default.nix b/pkgs/tools/networking/megatools/default.nix
index 1e6227359755..b4d420ea22da 100644
--- a/pkgs/tools/networking/megatools/default.nix
+++ b/pkgs/tools/networking/megatools/default.nix
@@ -1,48 +1,45 @@
 { lib
 , stdenv
 , fetchgit
-, autoreconfHook
+, asciidoc
+, docbook_xml_dtd_45
+, docbook2x
+, libxml2
+, meson
+, ninja
 , pkg-config
+, curl
 , glib
 , fuse
-, curl
-, glib-networking
-, asciidoc
-, libxml2
-, docbook_xsl
-, docbook_xml_dtd_45
-, libxslt
-, wrapGAppsNoGuiHook
 }:
 
 stdenv.mkDerivation rec {
   pname = "megatools";
-  version = "1.10.3";
+  version = "1.11.0";
 
   src = fetchgit {
     url = "https://megous.com/git/megatools";
-    rev = "5581d06e447b84d0101d36dc96ab72920eec1017";
-    sha256 = "1fh456kjsmdvpmvklkpi06h720yvhahd4rxa6cm5x818pl44p1r4";
+    rev = version;
+    sha256 = "sha256-Q9hMJBQBenufubbmeAw8Q8w+Oo+UcZLWathKNDwTv3s=";
   };
 
   nativeBuildInputs = [
     asciidoc
-    autoreconfHook
     docbook_xml_dtd_45
-    docbook_xsl
+    docbook2x
     libxml2
-    libxslt
+    meson
+    ninja
     pkg-config
-    wrapGAppsNoGuiHook
   ];
 
   buildInputs = [
     curl
     glib
-    glib-networking
   ] ++ lib.optionals stdenv.isLinux [ fuse ];
 
   enableParallelBuilding = true;
+  strictDeps = true;
 
   meta = with lib; {
     description = "Command line client for Mega.co.nz";
