From: "Jasper" <39903+jbg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libnice: Use OpenSSL rather than GnuTLS, don't use UPnP
Date: Sun, 15 Aug 2021 00:59:55 +0000
Message-ID: <134091.patch.03c4ce7c3190@nixpkgs.nixlore.dev>
In-Reply-To: <134091@nixpkgs.nixlore.dev>
References: <134091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134091/commits/03c4ce7c31902e620435c2d6bb6016805441f402
X-GitHub-Login: jbg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libnice/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/libnice/default.nix b/pkgs/development/libraries/libnice/default.nix
index 7c5043165f9d..2d83497753d1 100644
--- a/pkgs/development/libraries/libnice/default.nix
+++ b/pkgs/development/libraries/libnice/default.nix
@@ -10,9 +10,8 @@
 , docbook_xsl
 , docbook_xml_dtd_412
 , glib
-, gupnp-igd
 , gst_all_1
-, gnutls
+, openssl
 }:
 
 stdenv.mkDerivation rec {
@@ -52,8 +51,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     gst_all_1.gstreamer
     gst_all_1.gst-plugins-base
-    gnutls
-    gupnp-igd
+    openssl
   ];
 
   propagatedBuildInputs = [
