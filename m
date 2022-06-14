From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311: 3.11.0a7 -> 3.11.0b3
Date: Tue, 14 Jun 2022 22:58:31 +0000
Message-ID: <173998.c1155788011@nixpkgs.nixlore.dev>
In-Reply-To: <173998@nixpkgs.nixlore.dev>
References: <173998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173998#issuecomment-1155788011
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I doubt the issue has much to do with the SDK version requirements. Those calls are quite ancient and are available in the current SDK (e.g., `openpty` in `/nix/store/46qj01lcjz48wb4hc7mvn3mhb3syda7h-Libsystem-osx-10.11.6/include/util.h`).

The Libsystem the SDK is using on my system is `<hash>-Libsystem-1238.60.2`, but it also has both functions defined. Hmm. So I did some digging.

If I manually add `#include <util.h>` to `posixmodule.c`, Python builds again. According to `config.log`, that header and `openpty` are detected, so why isn’t it working? It turns out that the 10.12 SDK in nixpkgs also has `libutil.h` while the 11.0 SDK does not. Python assumes that `libutil.h` includes declarations of `openpty`, `login_tty`, and `forkpty`, which is not true on Darwin (though it is at least on FreeBSD).

This is the problem addressed by `./3.7/darwin-libutil.patch`, but it fails to apply due to https://github.com/python/cpython/pull/29658. I’ve included an updated patch below for Python 3.11.
```patch
diff --git a/Modules/posixmodule.c b/Modules/posixmodule.c
index 40229bce0f..3cc604930e 100644
--- a/Modules/posixmodule.c
+++ b/Modules/posixmodule.c
@@ -7258,7 +7258,7 @@ os_sched_getaffinity_impl(PyObject *module, pid_t pid)
 #ifdef HAVE_UTMP_H
 #include <utmp.h>
 #endif /* HAVE_UTMP_H */
-#elif defined(HAVE_LIBUTIL_H)
+#elif defined(HAVE_LIBUTIL_H) && !defined(__APPLE__)
 #include <libutil.h>
 #elif defined(HAVE_UTIL_H)
 #include <util.h>
```
