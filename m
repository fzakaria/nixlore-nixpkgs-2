From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Nextcloud Talk Desktop
Date: Fri, 05 Apr 2024 15:46:28 +0000
Message-ID: <253243.c2040134609@nixpkgs.nixlore.dev>
In-Reply-To: <253243@nixpkgs.nixlore.dev>
References: <253243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253243#issuecomment-2040134609
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Followup:

I've updated the version and using the same drv as above but running `strace` on the output binary I get:

```
getpid()                                = 70853
mprotect(0x36d4002fc000, 32768, PROT_READ|PROT_WRITE) = 0
readlink("/proc/self/exe", "/nix/store/qbwdm5rimggmdhgxfbi10"..., 4096) = 84
openat(AT_FDCWD, "/nix/store/qbwdm5rimggmdhgxfbi10fln039ahff3-nextcloud-talk-0.27.0/bin/icudtl.dat", O_RDONLY) = -1 ENOENT (No such file or directory)
futex(0x5581d1358ab8, FUTEX_WAKE_PRIVATE, 2147483647) = 0
openat(AT_FDCWD, "/etc/localtime", O_RDONLY|O_CLOEXEC) = 3
fstat(3, {st_mode=S_IFREG|0444, st_size=419, ...}) = 0
fstat(3, {st_mode=S_IFREG|0444, st_size=419, ...}) = 0
read(3, "TZif2\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\4\0\0\0\0"..., 4096) = 419
lseek(3, -248, SEEK_CUR)                = 171
read(3, "TZif2\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\4\0\0\0\0"..., 4096) = 248
close(3)                                = 0
write(2, "[0406/012215.050802:ERROR:icu_ut"..., 90[0406/012215.050802:ERROR:icu_util.cc(240)] Invalid file descriptor to ICU data received.
) = 90
--- SIGTRAP {si_signo=SIGTRAP, si_code=SI_KERNEL, si_addr=NULL} ---
+++ killed by SIGTRAP (core dumped) +++
Trace/breakpoint trap: oops, process 'strace' core dumped
Error: nu::shell::external_command

  × External command failed
   ╭─[entry #1:1:1]
 1 │ strace `/nix/store/qbwdm5rimggmdhgxfbi10fln039ahff3-nextcloud-talk-0.27.0/bin/Nextcloud Talk`
   · ───┬──
   ·    ╰── core dumped
   ╰────
  help: Trace/breakpoint trap: child process 'strace' core dumped
```

It looks like icudtl.dat is missing from the output of Nextcloud Talk. I've dug into the issue a bit and have found [this](https://github.com/nextcloud/desktop-client-blueprints) which has instructions on extracting a few files including `icudtl.dat` using CMAKE however only provides instructions on doing so under Windows.

I haven't been able to find many other packages inside nixpkgs where we do much with `icudtl.dat`.
