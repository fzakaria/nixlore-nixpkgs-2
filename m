From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mindustry fails to start
Date: Mon, 15 Mar 2021 21:12:05 +0000
Message-ID: <109798.c799755399@nixpkgs.nixlore.dev>
In-Reply-To: <109798@nixpkgs.nixlore.dev>
References: <109798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109798#issuecomment-799755399
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't seem to help. However, I do see that these files are generated in /tmp every time:
```
arc
b2da18653298600856021017078.tmp (partially random, but always starts with b2....)
hsperfdata_rick
jna-3500255
```
The b2da... file and the `libsdl-arc64.so` file which is dropped in the current working directory appear to be the same file (diff shows no differences).

This strace log may be onto something...
```
[pid 29340] <... openat resumed>)       = -1 ENOENT (No such file or directory)
[pid 29340] openat(AT_FDCWD, "/tmp/arc/b2da1865/libsdl-arc64.so", O_RDONLY|O_NONBLOCK <unfinished ...>
[pid 29340] <... openat resumed>)       = 10
[pid 29340] openat(AT_FDCWD, "/tmp/b2da18651644785283376836588.tmp", O_RDWR|O_CREAT|O_EXCL, 0666 <unfinished ...>
[pid 29340] <... openat resumed>)       = 10
[pid 29340] openat(AT_FDCWD, "/tmp/b2da18651644785283376836588.tmp", O_WRONLY|O_CREAT|O_TRUNC, 0666) = 10
[pid 29340] openat(AT_FDCWD, "/tmp/b2da18651644785283376836588.tmp", O_RDONLY) = 10
[pid 29340] openat(AT_FDCWD, "/tmp/b2da18651644785283376836588.tmp", O_RDONLY|O_CLOEXEC) = 10
[pid 29340] openat(AT_FDCWD, "/nix/store/k58g6biziz8vpk6zw5n9bym2c6wxjrpd-SDL2-2.0.14/lib/libSDL2.so", O_RDONLY|O_CLOEXEC) = 10
[pid 29340] openat(AT_FDCWD, "/nix/store/lv1wa6wryjdln5d349n9ypkrzyijnfz4-glew-2.2.0/lib/libGLEW.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 29340] openat(AT_FDCWD, "/tmp/b2da18651644785283376836588.tmp", O_RDONLY|O_NONBLOCK) = 10
[pid 29340] openat(AT_FDCWD, "/home/rick/.arc/b2da1865/libsdl-arc64.so", O_RDONLY) = 10
[pid 29340] openat(AT_FDCWD, "/home/rick/.arc/b2da1865/libsdl-arc64.so", O_RDONLY) = 10
[pid 29340] openat(AT_FDCWD, "/home/rick/.arc/b2da1865/libsdl-arc64.so", O_RDONLY|O_CLOEXEC) = 10
[pid 29340] openat(AT_FDCWD, "/nix/store/k58g6biziz8vpk6zw5n9bym2c6wxjrpd-SDL2-2.0.14/lib/libSDL2.so", O_RDONLY|O_CLOEXEC) = 10
[pid 29340] openat(AT_FDCWD, "/nix/store/lv1wa6wryjdln5d349n9ypkrzyijnfz4-glew-2.2.0/lib/libGLEW.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 29340] openat(AT_FDCWD, "/home/rick/.arc/b2da1865/libsdl-arc64.so", O_RDONLY|O_NONBLOCK) = 10
[pid 29340] openat(AT_FDCWD, ".temp/b2da1865/libsdl-arc64.so", O_RDONLY) = 10
[pid 29340] openat(AT_FDCWD, "/home/rick/tmp/empty/.temp/b2da1865/libsdl-arc64.so", O_RDONLY) = 10
[pid 29340] openat(AT_FDCWD, "/home/rick/tmp/empty/.temp/b2da1865/libsdl-arc64.so", O_RDONLY|O_CLOEXEC) = 10
[pid 29340] openat(AT_FDCWD, "/nix/store/k58g6biziz8vpk6zw5n9bym2c6wxjrpd-SDL2-2.0.14/lib/libSDL2.so", O_RDONLY|O_CLOEXEC) = 10
[pid 29340] openat(AT_FDCWD, "/nix/store/lv1wa6wryjdln5d349n9ypkrzyijnfz4-glew-2.2.0/lib/libGLEW.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 29340] openat(AT_FDCWD, "/home/rick/tmp/empty/.temp/b2da1865/libsdl-arc64.so", O_RDONLY|O_NONBLOCK) = 10
[pid 29340] openat(AT_FDCWD, "libsdl-arc64.so", O_RDONLY) = 10
[pid 29340] openat(AT_FDCWD, "/home/rick/tmp/empty/libsdl-arc64.so", O_RDONLY) = 10
[pid 29340] openat(AT_FDCWD, "/home/rick/tmp/empty/libsdl-arc64.so", O_RDONLY|O_CLOEXEC) = 10
[pid 29340] openat(AT_FDCWD, "/nix/store/k58g6biziz8vpk6zw5n9bym2c6wxjrpd-SDL2-2.0.14/lib/libSDL2.so", O_RDONLY|O_CLOEXEC) = 10
[pid 29340] openat(AT_FDCWD, "/nix/store/lv1wa6wryjdln5d349n9ypkrzyijnfz4-glew-2.2.0/lib/libGLEW.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 29340] openat(AT_FDCWD, "/home/rick/tmp/empty/libsdl-arc64.so", O_RDONLY|O_NONBLOCK) = 10
```
glew cannot be found? That doesn't look right. And apparently it drops files _everywhere_.
