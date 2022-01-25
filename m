From: "fabianx-ai" <fabianx-ai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add 9p virtfs support on Darwin
Date: Tue, 25 Jan 2022 21:02:07 +0000
Message-ID: <122420.c1021605236@nixpkgs.nixlore.dev>
In-Reply-To: <122420@nixpkgs.nixlore.dev>
References: <122420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-1021605236
X-GitHub-Login: fabianx-ai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per original feedback on v3 and request by current maintainer on new v2 defined XATTR_MAX_SIZE for P9 to not hardcode just a number.

```
diff --git a/hw/9pfs/9p.c b/hw/9pfs/9p.c
index 0581b58819..7aee0625b2 100644
--- a/hw/9pfs/9p.c
+++ b/hw/9pfs/9p.c
@@ -3944,14 +3944,6 @@ out_nofid:
     v9fs_string_free(&name);
 }
 
-#if defined(CONFIG_DARWIN) && !defined(XATTR_SIZE_MAX)
-/*
- * Darwin doesn't seem to define a maximum xattr size in its user
- * space header, but looking at the kernel source, HFS supports
- *  up to INT32_MAX, so use that as the maximum.
- */
-#define XATTR_SIZE_MAX INT32_MAX
-#endif
 static void coroutine_fn v9fs_xattrcreate(void *opaque)
 {
     int flags, rflags = 0;
@@ -3984,7 +3976,7 @@ static void coroutine_fn v9fs_xattrcreate(void *opaque)
         rflags |= XATTR_REPLACE;
     }
 
-    if (size > XATTR_SIZE_MAX) {
+    if (size > P9_XATTR_SIZE_MAX) {
         err = -E2BIG;
         goto out_nofid;
     }
diff --git a/hw/9pfs/9p.h b/hw/9pfs/9p.h
index 1567b67841..d5e51f5122 100644
--- a/hw/9pfs/9p.h
+++ b/hw/9pfs/9p.h
@@ -479,4 +479,7 @@ struct V9fsTransport {
     void        (*push_and_notify)(V9fsPDU *pdu);
 };
 
+/* Limit maximum size for XATTR */
+#define P9_XATTR_SIZE_MAX 65536
+
 #endif
```
