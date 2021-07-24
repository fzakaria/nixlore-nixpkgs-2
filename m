From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: fix 1.5.0 tests on darwin
Date: Sat, 24 Jul 2021 02:56:29 +0000
Message-ID: <131289.c885990458@nixpkgs.nixlore.dev>
In-Reply-To: <131289@nixpkgs.nixlore.dev>
References: <131289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131289#issuecomment-885990458
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it looks confusing because github shows the 'diff of a patch' which just looks weird.

This is what the diff of the final two files looks like before and after this patch:

```
--- a/playTests.sh
+++ b/playTests-fixed.sh
@@ -112,7 +112,6 @@ case "$OS" in
 esac
 
 case "$UNAME" in
-  Darwin) MD5SUM="md5 -r" ;;
   FreeBSD) MD5SUM="gmd5sum" ;;
   NetBSD) MD5SUM="md5 -n" ;;
   OpenBSD) MD5SUM="md5" ;;
@@ -120,14 +119,8 @@ case "$UNAME" in
 esac
 
 MTIME="stat -c %Y"
-case "$UNAME" in
-    Darwin | FreeBSD | OpenBSD | NetBSD) MTIME="stat -f %m" ;;
-esac
 
 GET_PERMS="stat -c %a"
-case "$UNAME" in
-    Darwin | FreeBSD | OpenBSD | NetBSD) GET_PERMS="stat -f %Lp" ;;
-esac
 
 assertFilePermissions() {
     STAT1=$($GET_PERMS "$1")
@@ -967,7 +960,6 @@ $MD5SUM dirTestDict/* > tmph1
 zstd -f --rm dirTestDict/* -D tmpDictC
 zstd -d --rm dirTestDict/*.zst -D tmpDictC  # note : use internal checksum by default
 case "$UNAME" in
-  Darwin) println "md5sum -c not supported on OS-X : test skipped" ;;  # not compatible with OS-X's md5
   *) $MD5SUM -c tmph1 ;;
 esac
 rm -rf dirTestDict
 ```
