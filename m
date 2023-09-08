From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.zstd: fix build failing due to zstd deprecations
Date: Fri, 08 Sep 2023 22:29:42 +0000
Message-ID: <254113.patch.286819bfedd0@nixpkgs.nixlore.dev>
In-Reply-To: <254113@nixpkgs.nixlore.dev>
References: <254113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254113/commits/286819bfedd02b19fba24c347fcac5bb52689de7
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not a derivation and not used like one, so must use applyPatches
to, well, apply the patches.
---
 pkgs/servers/http/nginx/modules.nix           | 18 ++++++---
 .../http/nginx/zstd-fix-deprecation.patch     | 39 +++++++++++++++++++
 2 files changed, 51 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/servers/http/nginx/zstd-fix-deprecation.patch

diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
index 498119877940..90c3c0f0a641 100644
--- a/pkgs/servers/http/nginx/modules.nix
+++ b/pkgs/servers/http/nginx/modules.nix
@@ -1,4 +1,5 @@
 { lib
+, applyPatches
 , config
 , fetchFromGitHub
 , fetchFromGitLab
@@ -1018,12 +1019,17 @@ let self = {
 
   zstd = {
     name = "zstd";
-    src = fetchFromGitHub {
-      name = "zstd";
-      owner = "tokers";
-      repo = "zstd-nginx-module";
-      rev = "25d88c262be47462cf90015ee7ebf6317b6848f9";
-      sha256 = "sha256-YRluKekhx1tb6e5IL1FPK05jPtzfQPaHI47cdada928=";
+    src = applyPatches {
+      src = fetchFromGitHub {
+        name = "zstd";
+        owner = "tokers";
+        repo = "zstd-nginx-module";
+        rev = "25d88c262be47462cf90015ee7ebf6317b6848f9";
+        sha256 = "sha256-YRluKekhx1tb6e5IL1FPK05jPtzfQPaHI47cdada928=";
+      };
+      patches = [
+        ./zstd-fix-deprecation.patch # https://github.com/tokers/zstd-nginx-module/pull/26
+      ];
     };
 
     inputs = [ zstd ];
diff --git a/pkgs/servers/http/nginx/zstd-fix-deprecation.patch b/pkgs/servers/http/nginx/zstd-fix-deprecation.patch
new file mode 100644
index 000000000000..fc3167ed0c0d
--- /dev/null
+++ b/pkgs/servers/http/nginx/zstd-fix-deprecation.patch
@@ -0,0 +1,39 @@
+From 61fe122c75d6720e9ea667ec7ec516b049aa091a Mon Sep 17 00:00:00 2001
+From: Andrew Marshall <andrew@johnandrewmarshall.com>
+Date: Thu, 7 Sep 2023 08:39:11 -0400
+Subject: [PATCH] bugfix: fix deprecation warning with zstd 1.5+
+
+See https://github.com/facebook/zstd/releases/tag/v1.5.0
+---
+ filter/ngx_http_zstd_filter_module.c | 11 +++++++++++
+ 1 file changed, 11 insertions(+)
+
+diff --git a/filter/ngx_http_zstd_filter_module.c b/filter/ngx_http_zstd_filter_module.c
+index d5784ba..a5e9d55 100644
+--- a/filter/ngx_http_zstd_filter_module.c
++++ b/filter/ngx_http_zstd_filter_module.c
+@@ -603,6 +603,16 @@ ngx_http_zstd_filter_create_cstream(ngx_http_request_t *r,
+     /* TODO use the advanced initialize functions */
+ 
+     if (zlcf->dict) {
++#if ZSTD_VERSION_MAJOR > 1 || (ZSTD_VERSION_MAJOR == 1 && ZSTD_VERSION_MINOR >= 5)
++        rc = ZSTD_CCtx_refCDict(cstream, zlcf->dict);
++        if (ZSTD_isError(rc)) {
++            ngx_log_error(NGX_LOG_ALERT, r->connection->log, 0,
++                          "ZSTD_CCtx_refCDict() failed: %s",
++                          ZSTD_getErrorName(rc));
++
++            goto failed;
++        }
++#else
+         rc = ZSTD_initCStream_usingCDict(cstream, zlcf->dict);
+         if (ZSTD_isError(rc)) {
+             ngx_log_error(NGX_LOG_ALERT, r->connection->log, 0,
+@@ -611,6 +621,7 @@ ngx_http_zstd_filter_create_cstream(ngx_http_request_t *r,
+ 
+             goto failed;
+         }
++#endif
+ 
+     } else {
+         rc = ZSTD_initCStream(cstream, zlcf->level);
