From: "Soner Sayakci" <s.sayakci@shopware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensearch: 2.6.0 -> 2.7.0
Date: Fri, 05 May 2023 13:09:14 +0000
Message-ID: <230115.patch.5ebd9561cfd8@nixpkgs.nixlore.dev>
In-Reply-To: <230115@nixpkgs.nixlore.dev>
References: <230115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230115/commits/5ebd9561cfd8bdefd3f8f05e214e06624fdbc290
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/search/opensearch/default.nix    |  9 ++++---
 .../opensearch/opensearch-home-fix.patch      | 26 -------------------
 2 files changed, 6 insertions(+), 29 deletions(-)
 delete mode 100644 pkgs/servers/search/opensearch/opensearch-home-fix.patch

diff --git a/pkgs/servers/search/opensearch/default.nix b/pkgs/servers/search/opensearch/default.nix
index fa860437fb51..609b71cffdf3 100644
--- a/pkgs/servers/search/opensearch/default.nix
+++ b/pkgs/servers/search/opensearch/default.nix
@@ -14,16 +14,15 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "opensearch";
-  version = "2.6.0";
+  version = "2.7.0";
 
   src = fetchurl {
     url = "https://artifacts.opensearch.org/releases/bundle/opensearch/${version}/opensearch-${version}-linux-x64.tar.gz";
-    hash = "sha256-qJrgWF8JCR4jmnF239gaiRr4Y7Tin0TyYjzxd1Q4Wko";
+    hash = "sha256-qghqFcwfGDtKVyJW3Hb9Ad8UPh2dfhzxwyCZOp7mGmM=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
   buildInputs = [ jre_headless util-linux ];
-  patches = [./opensearch-home-fix.patch ];
 
   installPhase = ''
     runHook preInstall
@@ -49,6 +48,10 @@ stdenvNoCC.mkDerivation rec {
   meta = {
     description = "Open Source, Distributed, RESTful Search Engine";
     homepage = "https://github.com/opensearch-project/OpenSearch";
+    sourceProvenance = with lib.sourceTypes; [
+      binaryBytecode
+      binaryNativeCode
+    ];
     license = lib.licenses.asl20;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ shyim ];
diff --git a/pkgs/servers/search/opensearch/opensearch-home-fix.patch b/pkgs/servers/search/opensearch/opensearch-home-fix.patch
deleted file mode 100644
index 25d0130d6d9b..000000000000
--- a/pkgs/servers/search/opensearch/opensearch-home-fix.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff -Naur a/bin/opensearch-env b/bin/opensearch-env
---- a/bin/opensearch-env	2017-12-12 13:31:51.000000000 +0100
-+++ b/bin/opensearch-env	2017-12-18 19:51:12.282809695 +0100
-@@ -19,18 +19,10 @@
-   fi
- done
- 
--# determine OpenSearch home; to do this, we strip from the path until we find
--# bin, and then strip bin (there is an assumption here that there is no nested
--# directory under bin also named bin)
--OPENSEARCH_HOME=`dirname "$SCRIPT"`
--
--# now make OPENSEARCH_HOME absolute
--OPENSEARCH_HOME=`cd "$OPENSEARCH_HOME"; pwd`
--
--while [ "`basename "$OPENSEARCH_HOME"`" != "bin" ]; do
--  OPENSEARCH_HOME=`dirname "$OPENSEARCH_HOME"`
--done
--OPENSEARCH_HOME=`dirname "$OPENSEARCH_HOME"`
-+if [ -z "$OPENSEARCH_HOME" ]; then
-+    echo "You must set the OPENSEARCH_HOME var" >&2
-+    exit 1
-+fi
- 
- # now set the classpath
- OPENSEARCH_CLASSPATH="$OPENSEARCH_HOME/lib/*"
\ No newline at end of file
