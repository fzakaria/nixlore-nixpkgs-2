From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsMusl.netbsd.install failing on staging-next
Date: Fri, 14 Oct 2022 14:10:37 +0000
Message-ID: <195986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195986
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build `pkgsMusl.netbsd.install` from staging-next

### Build log
```
In file included from /build/cvs-export/usr.sbin/mtree/getid.c:81:
/build/cvs-export/usr.sbin/mtree/extern.h:43:10: fatal error: fts.h: No such file or directory
   43 | #include <fts.h>
      |          ^~~~~~~
compilation terminated.
*** [getid.o] Error code 1
```
CC @alyssais @Ericson2314

Not sure where it broke, or what is the correct approach here, add self.fts to buildInputs? Should it use fts.h from netbsd fts always or only on musl?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/195986
