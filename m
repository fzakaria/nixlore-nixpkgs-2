From: "ewwhash" <ewwhash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xfce4-screensaver-configure ENOENT
Date: Mon, 21 Aug 2023 23:10:24 +0000
Message-ID: <250634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250634
X-GitHub-Login: ewwhash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Apparently there's a problem with wrapped command. When try to configure my screensaver (e.g. slideshow), it won't open. Opening it via terminal returns nothing. The command itself points to /nix/store/hash-xfce4-screensaver-version/bin/.xfce4-screensaver-configure-wrapped. Its a python script, but interpreter is set as #!/usr/bin/python3, which is obviously not available on nixos.

### Steps To Reproduce
Steps to reproduce the behavior:
`nix-shell -p xfce.xfce4-screensaver --command "xfce4-screensaver-configure"`

### Expected behavior
Configuration program should open

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/28766913/83acd235-82f8-4486-b82b-17f5f9f74239)

### Notify maintainers
[@symphorien](https://github.com/symphorien)

### Additional information
strace output:
```
execve("/run/current-system/sw/bin/xfce4-screensaver-configure", ["xfce4-screensaver-configure"], 0x7ffe62be0840 /* 72 vars */) = 0
brk(NULL)                               = 0x563000
arch_prctl(0x3001 /* ARCH_??? */, 0x7ffef773f130) = -1 EINVAL (Invalid argument)
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f1b35030000
access("/etc/ld-nix.so.preload", R_OK)  = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/ibp4camsx1mlllwzh32yyqcq2r2xsy1a-glibc-2.37-8/lib/glibc-hwcaps/x86-64-v3/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/ibp4camsx1mlllwzh32yyqcq2r2xsy1a-glibc-2.37-8/lib/glibc-hwcaps/x86-64-v3", 0x7ffef773e360, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/ibp4camsx1mlllwzh32yyqcq2r2xsy1a-glibc-2.37-8/lib/glibc-hwcaps/x86-64-v2/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/ibp4camsx1mlllwzh32yyqcq2r2xsy1a-glibc-2.37-8/lib/glibc-hwcaps/x86-64-v2", 0x7ffef773e360, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/ibp4camsx1mlllwzh32yyqcq2r2xsy1a-glibc-2.37-8/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\220<\2\0\0\0\0\0"..., 832) = 832
pread64(3, "\6\0\0\0\4\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0"..., 784, 64) = 784
newfstatat(3, "", {st_mode=S_IFREG|0555, st_size=2252696, ...}, AT_EMPTY_PATH) = 0
pread64(3, "\6\0\0\0\4\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0"..., 784, 64) = 784
mmap(NULL, 1990000, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f1b34e4a000
mmap(0x7f1b34e6c000, 1413120, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x22000) = 0x7f1b34e6c000
mmap(0x7f1b34fc5000, 360448, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x17b000) = 0x7f1b34fc5000
mmap(0x7f1b3501d000, 24576, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1d3000) = 0x7f1b3501d000
mmap(0x7f1b35023000, 52592, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f1b35023000
close(3)                                = 0
mmap(NULL, 12288, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f1b34e47000
arch_prctl(ARCH_SET_FS, 0x7f1b34e47740) = 0
set_tid_address(0x7f1b34e47a10)         = 20925
set_robust_list(0x7f1b34e47a20, 24)     = 0
rseq(0x7f1b34e48060, 0x20, 0, 0x53053053) = 0
mprotect(0x7f1b3501d000, 16384, PROT_READ) = 0
mprotect(0x403000, 4096, PROT_READ)     = 0
mprotect(0x7f1b35063000, 8192, PROT_READ) = 0
prlimit64(0, RLIMIT_STACK, NULL, {rlim_cur=8192*1024, rlim_max=RLIM64_INFINITY}) = 0
getrandom("\xff\x36\x5f\x57\xff\x08\x8a\x9f", 8, GRND_NONBLOCK) = 8
brk(NULL)                               = 0x563000
brk(0x584000)                           = 0x584000
execve("/nix/store/f00dg5p506lafrks73iyz68rbl3q8h7z-xfce4-screensaver-4.18.2/bin/.xfce4-screensaver-configure-wrapped", ["xfce4-screensaver-configure"], 0x7ffef773f298 /* 72 vars */) = -1 ENOENT (No such file or directory)
exit_group(-1)                          = ?
+++ exited with 255 +++
```
### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.7-zen1, NixOS, 23.11 (Tapir), 23.11.20230816.caac0eb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(chebuya): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/250634
