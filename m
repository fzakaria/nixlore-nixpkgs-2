From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/sane: cleanup & new option
Date: Tue, 16 Nov 2021 18:41:52 +0000
Message-ID: <137028.c970561922@nixpkgs.nixlore.dev>
In-Reply-To: <137028@nixpkgs.nixlore.dev>
References: <137028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137028#issuecomment-970561922
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would love to get rid of the frankly in-sane (pardon) setup right now:
```
> strace echo hi
execve("/nix/store/0nx80jwcpl5inklva7gyl9bw09mkxpk6-coreutils-8.32/bin/echo", ["echo", "hi"], 0x7ffc34fdeb28 /* 148 vars */) = 0
brk(NULL)                               = 0x1197000
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f8da8a4d000
access("/etc/ld-nix.so.preload", R_OK)  = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/jgk16ydwddb45lljlbiniqysxwyydnl1-sane-config/lib/sane/glibc-hwcaps/x86-64-v3/librt.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/jgk16ydwddb45lljlbiniqysxwyydnl1-sane-config/lib/sane/glibc-hwcaps/x86-64-v3", 0x7ffef3adf6e0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/jgk16ydwddb45lljlbiniqysxwyydnl1-sane-config/lib/sane/glibc-hwcaps/x86-64-v2/librt.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/jgk16ydwddb45lljlbiniqysxwyydnl1-sane-config/lib/sane/glibc-hwcaps/x86-64-v2", 0x7ffef3adf6e0, 0) = -1 ENOENT (No such file or directory)
<more>
```
(yes, `ld.so` prompts these for *every single executable*)

but I can’t really say if doing that breaks any workflows.
