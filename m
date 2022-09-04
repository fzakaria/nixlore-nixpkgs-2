From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `include-what-you-use` fails to find standard headers
Date: Sun, 04 Sep 2022 18:43:38 +0000
Message-ID: <189753.c1236394512@nixpkgs.nixlore.dev>
In-Reply-To: <189753@nixpkgs.nixlore.dev>
References: <189753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189753#issuecomment-1236394512
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a typical `FHS` system it Just Works:

```
# strace -f include-what-you-use -c a.c |& fgrep /include
execve("/usr/lib/llvm/14/bin/include-what-you-use", ["include-what-you-use", "-c", "a.c"], 0x7ffd4d90dc38 /* 31 vars */) = 0
readlink("/proc/self/exe", "/usr/lib/llvm/14/bin/include-wha"..., 4096) = 41
readlink("/proc/self/exe", "/usr/lib/llvm/14/bin/include-wha"..., 4096) = 41
readlink("/usr/lib/llvm/14/bin/include-what-you-use", 0x7ffcba7372d0, 1023) = -1 EINVAL (Invalid argument)
readlink("/usr/lib/llvm/14/bin/include-what-you-use", 0x7ffcba7372f0, 1023) = -1 EINVAL (Invalid argument)
newfstatat(AT_FDCWD, "/usr/include/x86_64-linux-gnu", 0x7ffcba7378a0, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/usr/lib/llvm/14/bin/../../../../lib/clang/14.0.6/include", {st_mode=S_IFDIR|0755, st_size=4674, ...}, 0) = 0
...
newfstatat(AT_FDCWD, "/usr/include", {st_mode=S_IFDIR|0755, st_size=7448, ...}, 0) = 0
openat(AT_FDCWD, "/usr/lib/llvm/14/bin/../../../../lib/clang/14.0.6/include/stdio.h", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/usr/include/stdio.h", O_RDONLY|O_CLOEXEC) = 3
```
