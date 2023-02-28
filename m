From: "tksldk" <sania.shaikh@ny.email.gs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Revert CVE-2022-43552 patch
Date: Tue, 28 Feb 2023 18:02:56 +0000
Message-ID: <218847.patch.9ef78871d3c9@nixpkgs.nixlore.dev>
In-Reply-To: <218847@nixpkgs.nixlore.dev>
References: <218847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218847/commits/9ef78871d3c9f09b2941ac609cc08284ee86a71d
X-GitHub-Login: tksldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On curl version upgrade, this patch is redundant and can cause build failures
---
 .../networking/curl/CVE-2022-43552.patch      | 78 -------------------
 pkgs/tools/networking/curl/default.nix        |  1 -
 2 files changed, 79 deletions(-)
 delete mode 100644 pkgs/tools/networking/curl/CVE-2022-43552.patch

diff --git a/pkgs/tools/networking/curl/CVE-2022-43552.patch b/pkgs/tools/networking/curl/CVE-2022-43552.patch
deleted file mode 100644
index 7984e2935deb..000000000000
--- a/pkgs/tools/networking/curl/CVE-2022-43552.patch
+++ /dev/null
@@ -1,78 +0,0 @@
-From e1e59a35f8322d750f8977d30cc39f0b2fd8dc74 Mon Sep 17 00:00:00 2001
-From: Daniel Stenberg <daniel@haxx.se>
-Date: Mon, 19 Dec 2022 08:38:37 +0100
-Subject: [PATCH] smb/telnet: do not free the protocol struct in *_done()
-
-It is managed by the generic layer.
-
-Reported-by: Trail of Bits
-
-Closes #10112
----
- lib/smb.c    | 14 ++------------
- lib/telnet.c |  3 ---
- 2 files changed, 2 insertions(+), 15 deletions(-)
-
-diff --git a/lib/smb.c b/lib/smb.c
-index a62e85814..dbab485c5 100644
---- a/lib/smb.c
-+++ b/lib/smb.c
-@@ -62,8 +62,6 @@ static CURLcode smb_connect(struct Curl_easy *data, bool *done);
- static CURLcode smb_connection_state(struct Curl_easy *data, bool *done);
- static CURLcode smb_do(struct Curl_easy *data, bool *done);
- static CURLcode smb_request_state(struct Curl_easy *data, bool *done);
--static CURLcode smb_done(struct Curl_easy *data, CURLcode status,
--                         bool premature);
- static CURLcode smb_disconnect(struct Curl_easy *data,
-                                struct connectdata *conn, bool dead);
- static int smb_getsock(struct Curl_easy *data, struct connectdata *conn,
-@@ -78,7 +76,7 @@ const struct Curl_handler Curl_handler_smb = {
-   "SMB",                                /* scheme */
-   smb_setup_connection,                 /* setup_connection */
-   smb_do,                               /* do_it */
--  smb_done,                             /* done */
-+  ZERO_NULL,                            /* done */
-   ZERO_NULL,                            /* do_more */
-   smb_connect,                          /* connect_it */
-   smb_connection_state,                 /* connecting */
-@@ -105,7 +103,7 @@ const struct Curl_handler Curl_handler_smbs = {
-   "SMBS",                               /* scheme */
-   smb_setup_connection,                 /* setup_connection */
-   smb_do,                               /* do_it */
--  smb_done,                             /* done */
-+  ZERO_NULL,                            /* done */
-   ZERO_NULL,                            /* do_more */
-   smb_connect,                          /* connect_it */
-   smb_connection_state,                 /* connecting */
-@@ -941,14 +939,6 @@ static CURLcode smb_request_state(struct Curl_easy *data, bool *done)
-   return CURLE_OK;
- }
- 
--static CURLcode smb_done(struct Curl_easy *data, CURLcode status,
--                         bool premature)
--{
--  (void) premature;
--  Curl_safefree(data->req.p.smb);
--  return status;
--}
--
- static CURLcode smb_disconnect(struct Curl_easy *data,
-                                struct connectdata *conn, bool dead)
- {
-diff --git a/lib/telnet.c b/lib/telnet.c
-index 923c7f82b..48cd0d743 100644
---- a/lib/telnet.c
-+++ b/lib/telnet.c
-@@ -1248,9 +1248,6 @@ static CURLcode telnet_done(struct Curl_easy *data,
- 
-   curl_slist_free_all(tn->telnet_vars);
-   tn->telnet_vars = NULL;
--
--  Curl_safefree(data->req.p.telnet);
--
-   return CURLE_OK;
- }
- 
--- 
-2.38.1
-
diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
index 4538c52259be..b9a5d4723134 100644
--- a/pkgs/tools/networking/curl/default.nix
+++ b/pkgs/tools/networking/curl/default.nix
@@ -59,7 +59,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./7.79.1-darwin-no-systemconfiguration.patch
-    ./CVE-2022-43552.patch
   ];
 
   outputs = [ "bin" "dev" "out" "man" "devdoc" ];
