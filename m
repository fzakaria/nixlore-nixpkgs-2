From: "tylerjl" <tylerjl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glusterfs: 10.1 -> 10.2
Date: Thu, 22 Dec 2022 18:46:06 +0000
Message-ID: <174688.c1363225745@nixpkgs.nixlore.dev>
In-Reply-To: <174688@nixpkgs.nixlore.dev>
References: <174688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174688#issuecomment-1363225745
X-GitHub-Login: tylerjl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I rebased this PR onto current `master` and the patch fails to apply - here's the change on top of `nixpkgs` that fixes it:


```patch
diff --git a/pkgs/tools/filesystems/glusterfs/ssl_cert_path.patch b/pkgs/tools/filesystems/glusterfs/ssl_cert_path.patch
index 5964e14787e..68f1cb7d7ad 100644
--- a/pkgs/tools/filesystems/glusterfs/ssl_cert_path.patch
+++ b/pkgs/tools/filesystems/glusterfs/ssl_cert_path.patch
@@ -1,5 +1,5 @@
 diff --git a/configure.ac b/configure.ac
-index fb8db11e9e..4c40683057 100644
+index 5c99ceadf0..190ba64dc2 100644
 --- a/configure.ac
 +++ b/configure.ac
 @@ -766,14 +766,10 @@ AS_IF([test "x$enable_fuse_notifications" != "xno"], [
@@ -7,7 +7,7 @@ index fb8db11e9e..4c40683057 100644
  dnl Find out OpenSSL trusted certificates path
  AC_MSG_CHECKING([for OpenSSL trusted certificates path])
 -SSL_CERT_PATH=$(openssl version -d | sed -e 's|OPENSSLDIR: "\(.*\)".*|\1|')
--if test -d $SSL_CERT_PATH 1>/dev/null 2>&1; then
+-if test -d "${SSL_CERT_PATH}" 1>/dev/null 2>&1; then
 -   AC_MSG_RESULT([$SSL_CERT_PATH])
 -   AC_DEFINE_UNQUOTED(SSL_CERT_PATH, ["$SSL_CERT_PATH"], [Path to OpenSSL trusted certificates.])
 -   AC_SUBST(SSL_CERT_PATH)
```

That tweak to the glusterfs `.patch` should let it build without problems (though this diff is against the glusterfs's v10.2 tag, and 10.3 is out, so maybe we should look at the updated rev).
