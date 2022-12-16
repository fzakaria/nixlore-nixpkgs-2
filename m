From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrsync: init at unstable-2022-05-08
Date: Fri, 16 Dec 2022 13:27:26 +0000
Message-ID: <206395.r1220850226@nixpkgs.nixlore.dev>
In-Reply-To: <206395@nixpkgs.nixlore.dev>
References: <206395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206395#pullrequestreview-1220850226
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built and tested successfully on `x86_64-linux` and `aarch64-linux`.

But it fails to build on darwin:
```
clang -g -W -Wall -Wextra -Wmissing-prototypes -Wstrict-prototypes -Wwrite-strings -Wno-unused-parameter   -c -o receiver.o receiver.c
receiver.c:63:19: error: use of undeclared identifier 'UTIME_NOW'
                ts[0].tv_nsec = UTIME_NOW;
                                ^
receiver.c:66:7: warning: implicit declaration of function 'futimens' is invalid in C99 [-Wimplicit-function-declaration]
                if (futimens(fd, ts) == -1) {
                    ^
receiver.c:124:19: error: use of undeclared identifier 'UTIME_NOW'
                ts[0].tv_nsec = UTIME_NOW;
                                ^
receiver.c:127:7: warning: implicit declaration of function 'utimensat' is invalid in C99 [-Wimplicit-function-declaration]
                if (utimensat(rootfd, path, ts, AT_SYMLINK_NOFOLLOW) == -1) {
                    ^
2 warnings and 2 errors generated.
make: *** [<builtin>: receiver.o] Error 1
```
So `meta.platforms` can't be `platforms.unix`. Maybe you want something like `platforms =  with platforms; linux ++ freebsd ++ netbsd ++ openbsd;`
