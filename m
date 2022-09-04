From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `include-what-you-use` fails to find standard headers
Date: Sun, 04 Sep 2022 18:02:58 +0000
Message-ID: <189753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189753
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproducer:
```
$ printf "#include <stdio.h>" > a.c
$ nix-shell -p include-what-you-use
$$ include-what-you-use -c a.c
a.c:1:10: fatal error: 'stdio.h' file not found
#include <stdio.h>
         ^~~~~~~~~
```
The problem here happens because `include-what-you-use` failed to embed system headers:
```
$ strace -f include-what-you-use -c a.c |& fgrep /include
newfstatat(AT_FDCWD, "/nix/store/i7dkz0zjzv4aiyc5zldsgj23mwn14kf8-include-what-you-use-0.18/lib/clang/14.0.6/include", 0x7ffcc0b326d0, 0) = -1 ENOENT (No such file or directory)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/189753
