From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btar: add -fcommon workaround
Date: Thu, 19 May 2022 14:46:22 +0000
Message-ID: <173632.c1131814856@nixpkgs.nixlore.dev>
In-Reply-To: <173632@nixpkgs.nixlore.dev>
References: <173632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173632#issuecomment-1131814856
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@viric , do you have a github mirror of the upstream repository by chance? I did not figure out the way to contribute proper fix upstream. Should be a matter of adding one typedef:
```diff
git diff -U10 loadindex.h | cat
diff --git a/loadindex.h b/loadindex.h
index b3f2e4d..051e948 100644
--- a/loadindex.h
+++ b/loadindex.h
@@ -1,13 +1,13 @@
 #include <sys/stat.h>

-struct IndexElem {
+typedef struct IndexElem {
     char *name;
     time_t mtime;
     int block;
     int nblocks;
     char *signature;
     int signaturelen;
     char seen;
     char is_dir;
 } *ptr;

```
