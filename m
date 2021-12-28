From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Failure to build pkgsMusl.libredirect
Date: Tue, 28 Dec 2021 00:14:40 +0000
Message-ID: <152404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152404
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attribute `pkgsMusl.libredirect` fails to build:

```
$ uname -a
Linux (none) 5.15.7 #1 SMP Sat Dec 11 21:04:53 UTC 2021 x86_64 GNU/Linux
$ git log --format='%ci %H' -1
2021-12-26 15:50:06 -0500 28e6997f6f7c6b31fe7f341de3eb0aab1872262a
$ nix-instantiate -A pkgsMusl.libredirect
[...]
[01m[Klibredirect.c:166:17:[m[K [01;31m[Kerror: [m[Kredefinition of ‘[01m[Kfopen[m[K’
  166 | WRAPPER(FILE *, [01;31m[Kfopen64[m[K)(const char * path, const char * mode)
      |                 [01;31m[K^~~~~~~[m[K
[01m[Klibredirect.c:28:34:[m[K [01;36m[Knote: [m[Kin definition of macro ‘[01m[KWRAPPER[m[K’
   28 |   #define WRAPPER(ret, name) ret [01;36m[Kname[m[K
      |                                  [01;36m[K^~~~[m[K
In file included from [01m[Klibredirect.c:2[m[K:
[01m[K/nix/store/mlijpwqjym7x7ch81jzmb85n3s1s5l9r-musl-1.2.2-dev/include/stdio.h:68:7:[m[K [01;36m[Knote: [m[Kprevious definition of ‘[01m[Kfopen[m[K’ was here
   68 | FILE *[01;36m[Kfopen[m[K(const char *__restrict, const char *__restrict);
      |       [01;36m[K^~~~~[m[K
```

Full build log is available here: https://gist.github.com/5b1c00e9c3d7b8d3cdc2a2ca40536670

---
GitHub: https://github.com/NixOS/nixpkgs/issues/152404
