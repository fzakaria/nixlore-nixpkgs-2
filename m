From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] libisds: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 22:33:27 +0000
Message-ID: <601560.patch.87831c950cfc@nixpkgs.nixlore.dev>
In-Reply-To: <601560@nixpkgs.nixlore.dev>
References: <601560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601560/commits/87831c950cfcbb7667b2c8f6f80dcad5da36e062
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212223327.wM_BWEJ4LR35R8M0N-styr8othsTnsCnFiQJAYTRz3s@z>

---
 pkgs/by-name/li/libisds/package.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libisds/package.nix b/pkgs/by-name/li/libisds/package.nix
index 1a99cb241907..e7b0dacdd408 100644
--- a/pkgs/by-name/li/libisds/package.nix
+++ b/pkgs/by-name/li/libisds/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   expat,
+  gettext,
   gpgme,
   libgcrypt,
   libxml2,
@@ -22,6 +23,18 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = [
     "--with-docbook-xsl-stylesheets=${docbook_xsl}/xml/xsl/docbook"
+    "--with-gpgme-prefix=${lib.getDev gpgme}"
+    "--with-libcurl=${lib.getDev curl}"
+    "--with-libgcrypt-prefix=${lib.getDev libgcrypt}"
+    "XML2_CONFIG=${lib.getExe' (lib.getDev libxml2) "xml2-config"}"
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    gettext
+    libxslt # xsltproc
   ];
 
   buildInputs = [
@@ -29,7 +42,6 @@ stdenv.mkDerivation (finalAttrs: {
     gpgme
     libgcrypt
     libxml2
-    libxslt
     curl
     docbook_xsl
   ];
