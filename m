From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] curl: apply patch for CVE-2023-32001
Date: Thu, 20 Jul 2023 10:54:57 +0000
Message-ID: <244475.patch.eddee0fbde77@nixpkgs.nixlore.dev>
In-Reply-To: <244475@nixpkgs.nixlore.dev>
References: <244475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244475/commits/eddee0fbde7722dc4e102ccfce36b4e14ff06d9e
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://curl.se/docs/CVE-2023-32001.html
---
 .../networking/curl/CVE-2023-32001.patch      | 34 +++++++++++++++++++
 pkgs/tools/networking/curl/default.nix        |  3 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/tools/networking/curl/CVE-2023-32001.patch

diff --git a/pkgs/tools/networking/curl/CVE-2023-32001.patch b/pkgs/tools/networking/curl/CVE-2023-32001.patch
new file mode 100644
index 000000000000..2c4ebe528d31
--- /dev/null
+++ b/pkgs/tools/networking/curl/CVE-2023-32001.patch
@@ -0,0 +1,34 @@
+From 0c667188e0c6cda615a036b8a2b4125f2c404dde Mon Sep 17 00:00:00 2001
+From: SaltyMilk <soufiane.elmelcaoui@gmail.com>
+Date: Mon, 10 Jul 2023 21:43:28 +0200
+Subject: [PATCH] fopen: optimize
+
+Closes #11419
+---
+ lib/fopen.c | 12 ++++++------
+ 1 file changed, 6 insertions(+), 6 deletions(-)
+
+diff --git a/lib/fopen.c b/lib/fopen.c
+index c9c9e3d6e73a2..b6e3cadddef65 100644
+--- a/lib/fopen.c
++++ b/lib/fopen.c
+@@ -56,13 +56,13 @@ CURLcode Curl_fopen(struct Curl_easy *data, const char *filename,
+   int fd = -1;
+   *tempname = NULL;
+ 
+-  if(stat(filename, &sb) == -1 || !S_ISREG(sb.st_mode)) {
+-    /* a non-regular file, fallback to direct fopen() */
+-    *fh = fopen(filename, FOPEN_WRITETEXT);
+-    if(*fh)
+-      return CURLE_OK;
++  *fh = fopen(filename, FOPEN_WRITETEXT);
++  if(!*fh)
+     goto fail;
+-  }
++  if(fstat(fileno(*fh), &sb) == -1 || !S_ISREG(sb.st_mode))
++    return CURLE_OK;
++  fclose(*fh);
++  *fh = NULL;
+ 
+   result = Curl_rand_hex(data, randsuffix, sizeof(randsuffix));
+   if(result)
diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
index 5ff2aef0b833..d1d80037b5e1 100644
--- a/pkgs/tools/networking/curl/default.nix
+++ b/pkgs/tools/networking/curl/default.nix
@@ -59,6 +59,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./7.79.1-darwin-no-systemconfiguration.patch
+
+    # Affected versions: 7.84.0 to and including 8.1.2
+    ./CVE-2023-32001.patch
   ];
 
   outputs = [ "bin" "dev" "out" "man" "devdoc" ];
