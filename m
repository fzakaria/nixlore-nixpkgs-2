From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] curl: add patch for CVE-2021-22898
Date: Fri, 11 Jun 2021 00:58:51 +0000
Message-ID: <126555.patch.a6c1c29e7a9e@nixpkgs.nixlore.dev>
In-Reply-To: <126555@nixpkgs.nixlore.dev>
References: <126555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126555/commits/a6c1c29e7a9ef9c96e225bc8045a3ed6ebd916b6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(partial cherry-pick of commit 742c60f6f839e23822d29b668071baa653253656)
---
 .../networking/curl/CVE-2021-22898.patch      | 25 +++++++++++++++++++
 pkgs/tools/networking/curl/default.nix        |  1 +
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/tools/networking/curl/CVE-2021-22898.patch

diff --git a/pkgs/tools/networking/curl/CVE-2021-22898.patch b/pkgs/tools/networking/curl/CVE-2021-22898.patch
new file mode 100644
index 000000000000..ea4d2cb37e87
--- /dev/null
+++ b/pkgs/tools/networking/curl/CVE-2021-22898.patch
@@ -0,0 +1,25 @@
+From 39ce47f219b09c380b81f89fe54ac586c8db6bde Mon Sep 17 00:00:00 2001
+From: Harry Sintonen <sintonen@iki.fi>
+Date: Fri, 7 May 2021 13:09:57 +0200
+Subject: [PATCH] telnet: check sscanf() for correct number of matches
+
+CVE-2021-22898
+
+Bug: https://curl.se/docs/CVE-2021-22898.html
+---
+ lib/telnet.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/lib/telnet.c b/lib/telnet.c
+index 26e0658ba9cc..fdd137fb0c04 100644
+--- a/lib/telnet.c
++++ b/lib/telnet.c
+@@ -922,7 +922,7 @@ static void suboption(struct Curl_easy *data)
+         size_t tmplen = (strlen(v->data) + 1);
+         /* Add the variable only if it fits */
+         if(len + tmplen < (int)sizeof(temp)-6) {
+-          if(sscanf(v->data, "%127[^,],%127s", varname, varval)) {
++          if(sscanf(v->data, "%127[^,],%127s", varname, varval) == 2) {
+             msnprintf((char *)&temp[len], sizeof(temp) - len,
+                       "%c%s%c%s", CURL_NEW_ENV_VAR, varname,
+                       CURL_NEW_ENV_VALUE, varval);
diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
index 99a92891db2f..88cd75f3fd93 100644
--- a/pkgs/tools/networking/curl/default.nix
+++ b/pkgs/tools/networking/curl/default.nix
@@ -47,6 +47,7 @@ stdenv.mkDerivation rec {
   patches = [
     ./7.74.0-CVE-2021-22876.patch
     ./7.74.0-CVE-2021-22890.patch
+    ./CVE-2021-22898.patch
   ];
 
   outputs = [ "bin" "dev" "out" "man" "devdoc" ];
