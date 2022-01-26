From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] opentracker: add overridable build flags
Date: Wed, 26 Jan 2022 01:38:31 +0000
Message-ID: <156795.patch.6012c686544d@nixpkgs.nixlore.dev>
In-Reply-To: <156795@nixpkgs.nixlore.dev>
References: <156795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156795/commits/6012c686544dc1731dc1c03d7a985f91789ea204
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/p2p/opentracker/default.nix    | 56 ++++++++++++++++++-
 1 file changed, 55 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/p2p/opentracker/default.nix b/pkgs/applications/networking/p2p/opentracker/default.nix
index aeb904f1af46..e2b0c16c03b5 100644
--- a/pkgs/applications/networking/p2p/opentracker/default.nix
+++ b/pkgs/applications/networking/p2p/opentracker/default.nix
@@ -1,4 +1,46 @@
-{ lib, stdenv, fetchgit, libowfat, zlib, nixosTests }:
+{ lib
+, stdenv
+, fetchgit
+, libowfat
+, zlib
+, nixosTests
+, ipv6 ? false
+, blacklist ? false
+, whitelist ? false
+, syncLive ? false
+, ipFromQueryString ? false
+, restrictStats ? true
+, ipFromProxy ? false
+, fullLogNetwork ? false
+, logNumWant ? false
+, modestFullScrape ? fullscrape
+, spotWoodpecker ? false
+, fullscrape ? false
+}:
+
+assert !blacklist || !whitelist;
+
+let
+  features = {
+    V6 = ipv6;
+    ACCESSLIST_BLACK = blacklist;
+    ACCESSLIST_WHITE = whitelist;
+    SYNC_LIVE = syncLive;
+    IP_FROM_QUERY_STRING = ipFromQueryString;
+    COMPRESSION_GZIP = true;
+    COMPRESSION_GZIP_ALWAYS = false;
+    LOG_NETWORKS = false;
+    RESTRICT_STATS = restrictStats;
+    IP_FROM_PROXY = ipFromProxy;
+    FULLLOG_NETWORKS = fullLogNetwork;
+    LOG_NUMWANT = logNumWant;
+    MODEST_FULLSCRAPES = modestFullScrape;
+    SPOT_WOODPECKER = spotWoodpecker;
+    SYSLOGS = false;
+    DEV_RANDOM = false;
+    FULLSCRAPE = fullscrape;
+  };
+in
 
 stdenv.mkDerivation {
   pname = "opentracker";
@@ -12,6 +54,18 @@ stdenv.mkDerivation {
 
   buildInputs = [ libowfat zlib ];
 
+  /* FEATURES flag contains spaces so we have to add it this way
+     see https://nixos.org/manual/nixpkgs/stable/#var-stdenv-makeFlagsArray
+  */
+  preBuild = ''
+    makeFlagsArray+=('FEATURES=${
+      lib.concatMapStringsSep
+        " "
+        (name: "-DWANT_${name}")
+        (lib.attrNames (lib.filterAttrs (_: use: use) features))
+    }')
+  '';
+
   makeFlags = [
     "LIBOWFAT_HEADERS=${libowfat}/include/libowfat"
     "LIBOWFAT_LIBRARY=${libowfat}/lib"
