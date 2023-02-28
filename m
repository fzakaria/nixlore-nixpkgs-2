From: "tksldk" <sania.shaikh@ny.email.gs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Revert CVE-2022-43551 patch
Date: Tue, 28 Feb 2023 18:02:55 +0000
Message-ID: <218847.patch.d3be94ce5c1c@nixpkgs.nixlore.dev>
In-Reply-To: <218847@nixpkgs.nixlore.dev>
References: <218847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218847/commits/d3be94ce5c1c20e6747573b06875204fcd582570
X-GitHub-Login: tksldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch is taken care of in newer curl version 7.87.0
---
 .../networking/curl/CVE-2022-43551.patch      | 32 -------------------
 pkgs/tools/networking/curl/default.nix        |  1 -
 2 files changed, 33 deletions(-)
 delete mode 100644 pkgs/tools/networking/curl/CVE-2022-43551.patch

diff --git a/pkgs/tools/networking/curl/CVE-2022-43551.patch b/pkgs/tools/networking/curl/CVE-2022-43551.patch
deleted file mode 100644
index 96e72a448e58..000000000000
--- a/pkgs/tools/networking/curl/CVE-2022-43551.patch
+++ /dev/null
@@ -1,32 +0,0 @@
-From 3e2bbdf2c8651036fb2be0889f9098c7bb02870d Mon Sep 17 00:00:00 2001
-From: Daniel Stenberg <daniel@haxx.se>
-Date: Mon, 19 Dec 2022 08:36:55 +0100
-Subject: [PATCH] http: use the IDN decoded name in HSTS checks
-
-Otherwise it stores the info HSTS into the persistent cache for the IDN
-name which will not match when the HSTS status is later checked for
-using the decoded name.
-
-Reported-by: Hiroki Kurosawa
-
-Closes #10111
----
- lib/http.c | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/lib/http.c b/lib/http.c
-index f57859e8b..45bb25a2f 100644
---- a/lib/http.c
-+++ b/lib/http.c
-@@ -3724,7 +3724,7 @@ CURLcode Curl_http_header(struct Curl_easy *data, struct connectdata *conn,
- #endif
-             )) {
-     CURLcode check =
--      Curl_hsts_parse(data->hsts, data->state.up.hostname,
-+      Curl_hsts_parse(data->hsts, conn->host.name,
-                       headp + strlen("Strict-Transport-Security:"));
-     if(check)
-       infof(data, "Illegal STS header skipped");
--- 
-2.38.1
-
diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
index 0aeb5e006279..4538c52259be 100644
--- a/pkgs/tools/networking/curl/default.nix
+++ b/pkgs/tools/networking/curl/default.nix
@@ -59,7 +59,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./7.79.1-darwin-no-systemconfiguration.patch
-    ./CVE-2022-43551.patch
     ./CVE-2022-43552.patch
   ];
 
