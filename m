From: "fabianx-ai" <fabianx-ai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add 9p virtfs support on Darwin
Date: Tue, 25 Jan 2022 20:15:32 +0000
Message-ID: <122420.c1021569916@nixpkgs.nixlore.dev>
In-Reply-To: <122420@nixpkgs.nixlore.dev>
References: <122420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-1021569916
X-GitHub-Login: fabianx-ai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@willcohen Here you go:
```
diff --git a/tests/qtest/virtio-9p-test.c b/tests/qtest/virtio-9p-test.c
index 41fed41de1..6bcf89f0f8 100644
--- a/tests/qtest/virtio-9p-test.c
+++ b/tests/qtest/virtio-9p-test.c
@@ -1270,7 +1270,7 @@ static void fs_unlinkat_dir(void *obj, void *data, QGuestAllocator *t_alloc)
     /* ... and is actually a directory */
     g_assert((st.st_mode & S_IFMT) == S_IFDIR);
 
-    do_unlinkat(v9p, "/", "02", AT_REMOVEDIR);
+    do_unlinkat(v9p, "/", "02", P9_DOTL_AT_REMOVEDIR);
     /* directory should be gone now */
     g_assert(stat(new_dir, &st) != 0);
```
```Signed-Off-by: Fabian Franz <github at fabian-franz.de>```
The test was just doing a wrong assumption and was added after the original patch had been supplied.

All tests pass with that.

And I agree once the remaining feedback on the statfs.h has been incorporated we should be ready for v3.

I also researched that the fchdir_thread sys call has been existing since 2008 so it's still the best choice to implement that unless we want to add a global lock. I am willing to take that risk and the maintainers should as well.
