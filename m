From: "fabianx-ai" <fabianx-ai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add 9p virtfs support on Darwin
Date: Tue, 25 Jan 2022 17:51:23 +0000
Message-ID: <122420.c1021453702@nixpkgs.nixlore.dev>
In-Reply-To: <122420@nixpkgs.nixlore.dev>
References: <122420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-1021453702
X-GitHub-Login: fabianx-ai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Synth tests pass with this:
```
diff --git a/hw/9pfs/9p.c b/hw/9pfs/9p.c
index d671995aa4..0581b58819 100644
--- a/hw/9pfs/9p.c
+++ b/hw/9pfs/9p.c
@@ -2242,7 +2242,8 @@ static int v9fs_dent_telldir(V9fsPDU *pdu, V9fsFidState *fidp,
      * However, it does not appear to be supported on all file systems,
      * so use telldir for correctness.
      */
-    return telldir(fidp->fs.dir.stream);
+    return v9fs_co_telldir(pdu, fidp);
+
 #else
     return dent->d_off;
 #endif
diff --git a/hw/9pfs/codir.c b/hw/9pfs/codir.c
index 78aca1d98b..c1b5694f3f 100644
--- a/hw/9pfs/codir.c
+++ b/hw/9pfs/codir.c
@@ -168,7 +168,7 @@ static int do_readdir_many(V9fsPDU *pdu, V9fsFidState *fidp,
 
         size += len;
 #ifdef CONFIG_DARWIN
-        saved_dir_pos = telldir(fidp->fs.dir.stream);
+        saved_dir_pos = s->ops->telldir(&s->ctx, &fidp->fs);
 #else
         saved_dir_pos = dent->d_off;
 #endif
```
Only unlinkat from the local tests is still failing 👍

If you need:
```Signed-Off-by: Fabian Franz <github at fabian-franz.de>```
