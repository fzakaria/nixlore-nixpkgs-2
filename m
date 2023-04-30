From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] curl: apply slightly modified CVE patches
Date: Sun, 30 Apr 2023 08:41:31 +0000
Message-ID: <229082.patch.d877de0f3e54@nixpkgs.nixlore.dev>
In-Reply-To: <229082@nixpkgs.nixlore.dev>
References: <229082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229082/commits/d877de0f3e540a5394bc966e0b56935f3863755b
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: CVE-2023-23914 CVE-2023-23915 CVE-2023-23916

The modifications are really trivial, mostly reduction of context.
The conflicts (changes in the context) seemed quite safe,
in terms of possibility of interacting with each other.
(I only had a quick look but it seemed clear.)

The two HSTS CVEs are fixed by the same commit; see:
https://curl.se/docs/CVE-2023-23914.html
---
 pkgs/tools/networking/curl/CVE-2023-23915.patch |  7 ++-----
 pkgs/tools/networking/curl/CVE-2023-23916.patch | 13 ++++---------
 pkgs/tools/networking/curl/default.nix          |  2 ++
 3 files changed, 8 insertions(+), 14 deletions(-)

diff --git a/pkgs/tools/networking/curl/CVE-2023-23915.patch b/pkgs/tools/networking/curl/CVE-2023-23915.patch
index 9afffc56bc3a..6652d1b6a6c1 100644
--- a/pkgs/tools/networking/curl/CVE-2023-23915.patch
+++ b/pkgs/tools/networking/curl/CVE-2023-23915.patch
@@ -61,12 +61,9 @@ diff --git a/lib/hsts.c b/lib/hsts.c
 index c449120f3148b..339237be1c621 100644
 --- a/lib/hsts.c
 +++ b/lib/hsts.c
-@@ -39,6 +39,7 @@
- #include "parsedate.h"
- #include "fopen.h"
- #include "rename.h"
-+#include "share.h"
+@@ -39,3 +39,4 @@
  
++#include "share.h"
  /* The last 3 #include files should be in this order */
  #include "curl_printf.h"
 @@ -551,4 +552,18 @@ CURLcode Curl_hsts_loadcb(struct Curl_easy *data, struct hsts *h)
diff --git a/pkgs/tools/networking/curl/CVE-2023-23916.patch b/pkgs/tools/networking/curl/CVE-2023-23916.patch
index 8e4c70751e35..4db318a8660c 100644
--- a/pkgs/tools/networking/curl/CVE-2023-23916.patch
+++ b/pkgs/tools/networking/curl/CVE-2023-23916.patch
@@ -19,14 +19,10 @@ diff --git a/lib/content_encoding.c b/lib/content_encoding.c
 index a68474df85de6..2bd4fef6481c7 100644
 --- a/lib/content_encoding.c
 +++ b/lib/content_encoding.c
-@@ -1047,7 +1047,6 @@ CURLcode Curl_build_unencoding_stack(struct Curl_easy *data,
-                                      const char *enclist, int is_transfer)
+@@ -1047,3 +1047,2 @@ CURLcode Curl_build_unencoding_stack(struct Curl_easy *data,
  {
    struct SingleRequest *k = &data->req;
 -  int counter = 0;
-   unsigned int order = is_transfer? 2: 1;
- 
-   do {
 @@ -1084,9 +1083,9 @@ CURLcode Curl_build_unencoding_stack(struct Curl_easy *data,
        if(!encoding)
          encoding = &error_encoding;  /* Defer error at stack use. */
@@ -56,12 +52,11 @@ diff --git a/tests/data/Makefile.inc b/tests/data/Makefile.inc
 index 533325d98f03c..762c41ca24760 100644
 --- a/tests/data/Makefile.inc
 +++ b/tests/data/Makefile.inc
-@@ -68,7 +68,7 @@ test380 test381 test383 test384 test385 test386 test387 test388 test389 \
+@@ -68,6 +68,7 @@ test380 test381 test383 test384 test385 test386 test387 test388 test389 \
  test390 test391 test392 test393 test394 test395 test396 test397 test398 \
  test399 test400 test401 test402 test403 test404 test405 test406 test407 \
- test408 test409 test410 test411 test412 test413 test414 test415 test416 \
--test417 \
-+test417 test418 \
+ test408 test409 test410 test411 test412 test413 test414 test415 \
++test418 \
  \
  test430 test431 test432 test433 test434 test435 test436 \
  \
diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
index 3c596ff1f9d2..0d765b6eda08 100644
--- a/pkgs/tools/networking/curl/default.nix
+++ b/pkgs/tools/networking/curl/default.nix
@@ -61,6 +61,8 @@ stdenv.mkDerivation (finalAttrs: {
     ./7.79.1-darwin-no-systemconfiguration.patch
     ./CVE-2022-43551.patch
     ./CVE-2022-43552.patch
+    ./CVE-2023-23915.patch # also fixes CVE-2023-23914
+    ./CVE-2023-23916.patch
   ];
 
   outputs = [ "bin" "dev" "out" "man" "devdoc" ];
