From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] nautilus-python: Fix build with Nautilus 43
Date: Thu, 08 Sep 2022 00:04:35 +0000
Message-ID: <190218.patch.1ae8416e2309@nixpkgs.nixlore.dev>
In-Reply-To: <190218@nixpkgs.nixlore.dev>
References: <190218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190218/commits/1ae8416e2309a234056bac7ecb7b229ed4d8faa6
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/misc/nautilus-python/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/desktops/gnome/misc/nautilus-python/default.nix b/pkgs/desktops/gnome/misc/nautilus-python/default.nix
index c1d58e2dbda9..db304bcf5859 100644
--- a/pkgs/desktops/gnome/misc/nautilus-python/default.nix
+++ b/pkgs/desktops/gnome/misc/nautilus-python/default.nix
@@ -1,9 +1,11 @@
 { stdenv
 , lib
+, fetchpatch
 , substituteAll
 , fetchurl
 , pkg-config
 , which
+, autoreconfHook
 , gtk-doc
 , docbook_xsl
 , docbook_xml_dtd_412
@@ -33,11 +35,19 @@ stdenv.mkDerivation rec {
         python3.pkgs.pygobject3
       ];
     })
+
+    # Fix build with Nautilus 43.
+    # https://gitlab.gnome.org/GNOME/nautilus-python/-/merge_requests/9
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/nautilus-python/commit/1691b2eb88c8b9134c6fa06da0858f7b5bb74c72.patch";
+      sha256 = "dY9KrLorYlGTbKSLObRmffJwJfHwz48kCsInGGByIOI=";
+    })
   ];
 
   nativeBuildInputs = [
     pkg-config
     which
+    autoreconfHook
     gtk-doc
     docbook_xsl
     docbook_xml_dtd_412
