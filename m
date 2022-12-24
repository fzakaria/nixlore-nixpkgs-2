From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 71/85] curl: backport 7.87.0 security fixes
Date: Sat, 24 Dec 2022 16:35:37 +0000
Message-ID: <207589.patch.85a5572ca489@nixpkgs.nixlore.dev>
In-Reply-To: <207589@nixpkgs.nixlore.dev>
References: <207589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207589/commits/85a5572ca48967153066410819ab4082fab8641d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://curl.se/docs/CVE-2022-43551.html
https://curl.se/docs/CVE-2022-43552.html

Fixes: CVE-2022-43551, CVE-2022-43552
---
 .../networking/curl/CVE-2022-43551.patch      | 32 ++++++++
 .../networking/curl/CVE-2022-43552.patch      | 78 +++++++++++++++++++
 pkgs/tools/networking/curl/default.nix        |  2 +
 3 files changed, 112 insertions(+)
 create mode 100644 pkgs/tools/networking/curl/CVE-2022-43551.patch
 create mode 100644 pkgs/tools/networking/curl/CVE-2022-43552.patch

diff --git a/pkgs/tools/networking/curl/CVE-2022-43551.patch b/pkgs/tools/networking/curl/CVE-2022-43551.patch
new file mode 100644
index 000000000000..fd6684e1b634
--- /dev/null
+++ b/pkgs/tools/networking/curl/CVE-2022-43551.patch
@@ -0,0 +1,32 @@
+From b0d4cffd80ff133ddf22848011ff697d481f8655 Mon Sep 17 00:00:00 2001
+From: Daniel Stenberg <daniel@haxx.se>
+Date: Mon, 19 Dec 2022 08:36:55 +0100
+Subject: [PATCH] http: use the IDN decoded name in HSTS checks
+
+Otherwise it stores the info HSTS into the persistent cache for the IDN
+name which will not match when the HSTS status is later checked for
+using the decoded name.
+
+Reported-by: Hiroki Kurosawa
+
+Closes #10111
+---
+ lib/http.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/lib/http.c b/lib/http.c
+index b215307dc..3adb57200 100644
+--- a/lib/http.c
++++ b/lib/http.c
+@@ -3643,7 +3643,7 @@ CURLcode Curl_http_header(struct Curl_easy *data, struct connectdata *conn,
+   else if(data->hsts && checkprefix("Strict-Transport-Security:", headp) &&
+           (conn->handler->flags & PROTOPT_SSL)) {
+     CURLcode check =
+-      Curl_hsts_parse(data->hsts, data->state.up.hostname,
++      Curl_hsts_parse(data->hsts, conn->host.name,
+                       headp + strlen("Strict-Transport-Security:"));
+     if(check)
+       infof(data, "Illegal STS header skipped");
+-- 
+2.38.1
+
diff --git a/pkgs/tools/networking/curl/CVE-2022-43552.patch b/pkgs/tools/networking/curl/CVE-2022-43552.patch
new file mode 100644
index 000000000000..edadda50c9a2
--- /dev/null
+++ b/pkgs/tools/networking/curl/CVE-2022-43552.patch
@@ -0,0 +1,78 @@
+From 10542332532302f0c3d99f90696574adf24228a6 Mon Sep 17 00:00:00 2001
+From: Daniel Stenberg <daniel@haxx.se>
+Date: Mon, 19 Dec 2022 08:38:37 +0100
+Subject: [PATCH] smb/telnet: do not free the protocol struct in *_done()
+
+It is managed by the generic layer.
+
+Reported-by: Trail of Bits
+
+Closes #10112
+---
+ lib/smb.c    | 14 ++------------
+ lib/telnet.c |  3 ---
+ 2 files changed, 2 insertions(+), 15 deletions(-)
+
+diff --git a/lib/smb.c b/lib/smb.c
+index 8f44704a2..a8b729872 100644
+--- a/lib/smb.c
++++ b/lib/smb.c
+@@ -60,8 +60,6 @@ static CURLcode smb_connect(struct Curl_easy *data, bool *done);
+ static CURLcode smb_connection_state(struct Curl_easy *data, bool *done);
+ static CURLcode smb_do(struct Curl_easy *data, bool *done);
+ static CURLcode smb_request_state(struct Curl_easy *data, bool *done);
+-static CURLcode smb_done(struct Curl_easy *data, CURLcode status,
+-                         bool premature);
+ static CURLcode smb_disconnect(struct Curl_easy *data,
+                                struct connectdata *conn, bool dead);
+ static int smb_getsock(struct Curl_easy *data, struct connectdata *conn,
+@@ -76,7 +74,7 @@ const struct Curl_handler Curl_handler_smb = {
+   "SMB",                                /* scheme */
+   smb_setup_connection,                 /* setup_connection */
+   smb_do,                               /* do_it */
+-  smb_done,                             /* done */
++  ZERO_NULL,                            /* done */
+   ZERO_NULL,                            /* do_more */
+   smb_connect,                          /* connect_it */
+   smb_connection_state,                 /* connecting */
+@@ -103,7 +101,7 @@ const struct Curl_handler Curl_handler_smbs = {
+   "SMBS",                               /* scheme */
+   smb_setup_connection,                 /* setup_connection */
+   smb_do,                               /* do_it */
+-  smb_done,                             /* done */
++  ZERO_NULL,                            /* done */
+   ZERO_NULL,                            /* do_more */
+   smb_connect,                          /* connect_it */
+   smb_connection_state,                 /* connecting */
+@@ -939,14 +937,6 @@ static CURLcode smb_request_state(struct Curl_easy *data, bool *done)
+   return CURLE_OK;
+ }
+ 
+-static CURLcode smb_done(struct Curl_easy *data, CURLcode status,
+-                         bool premature)
+-{
+-  (void) premature;
+-  Curl_safefree(data->req.p.smb);
+-  return status;
+-}
+-
+ static CURLcode smb_disconnect(struct Curl_easy *data,
+                                struct connectdata *conn, bool dead)
+ {
+diff --git a/lib/telnet.c b/lib/telnet.c
+index 2abfcd952..8ec3ac2c1 100644
+--- a/lib/telnet.c
++++ b/lib/telnet.c
+@@ -1246,9 +1246,6 @@ static CURLcode telnet_done(struct Curl_easy *data,
+ 
+   curl_slist_free_all(tn->telnet_vars);
+   tn->telnet_vars = NULL;
+-
+-  Curl_safefree(data->req.p.telnet);
+-
+   return CURLE_OK;
+ }
+ 
+-- 
+2.38.1
+
diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
index d95d8069fbbd..ba6cb9dc3cde 100644
--- a/pkgs/tools/networking/curl/default.nix
+++ b/pkgs/tools/networking/curl/default.nix
@@ -87,6 +87,8 @@ stdenv.mkDerivation rec {
     ./CVE-2022-32221.patch
     ./CVE-2022-42915.patch
     ./CVE-2022-42916.patch
+    ./CVE-2022-43551.patch
+    ./CVE-2022-43552.patch
   ] ++ lib.optional patchNetrcRegression ./netrc-regression.patch;
 
   patchFlags = [ "-p1" "--binary" ];
