From: "permezel" <permezel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xen does not build on EFI systems, deprecated checks being performed
Date: Fri, 03 Nov 2023 06:54:32 +0000
Message-ID: <127404.c1791960355@nixpkgs.nixlore.dev>
In-Reply-To: <127404@nixpkgs.nixlore.dev>
References: <127404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127404#issuecomment-1791960355
X-GitHub-Login: permezel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have removed the assertion, but I cannot activate.  There is a bug where if you are running on a non-Xen system, enable Xen, and attempt to activate, you get an error because Xen-stored (or something) service cannot read `/proc/xen/`.

If one ignores this, and reboots, at boot time, there is an error due to "xenfs" kmod not loading.

I find that my currently booted system has a "xenfs.ko.xz" in `/run/booted-system/kernel-modules/lib/modules/6.1.61/kernel/drivers/xen/` but it fails to insert.  It depends on `xen-privcmd` which is also there and which also fails to load.

```
┌──(dap 💀 nuc10)-[/nix/store/shy6qfl778rsn3pk5kc6z80z1gmryxmp-nixos-system-nuc10-xen-23.11.20231102.dirty]
└─% sudo modprobe -v -v --show-depends xen-privcmd
modprobe: INFO: custom logging function 0x40cf40 registered
insmod /run/booted-system/kernel-modules/lib/modules/6.1.61/kernel/drivers/xen/xen-privcmd.ko.xz 
modprobe: INFO: context 0xa8a4a0 released
┌──(dap 💀 nuc10)-[/nix/store/shy6qfl778rsn3pk5kc6z80z1gmryxmp-nixos-system-nuc10-xen-23.11.20231102.dirty]
└─% sudo insmod /run/booted-system/kernel-modules/lib/modules/6.1.61/kernel/drivers/xen/xen-privcmd.ko.xz
insmod: ERROR: could not insert module /run/booted-system/kernel-modules/lib/modules/6.1.61/kernel/drivers/xen/xen-privcmd.ko.xz: No such device
```

I am currently nixing (is that a verb?) on  `nixpkgs:23.11` I cloned today (in order to fix the EFI assertion) so perhaps that is an issue.
I will see if I can checkout the 23.05 commit, but don't expect much luck there.

Xen seems to be pretty much dead, which is sad.  Yes, i know Qubes-OS uses it.  And boots with UEFI with no problems,

FWIW, here is an `strace` of an attempt to load the `xen-privcmd.ko.xz`:

```
┌──(dap 💀 nuc10)-[/nix/store/shy6qfl778rsn3pk5kc6z80z1gmryxmp-nixos-system-nuc10-xen-23.11.20231102.dirty]
└─% sudo strace insmod /run/booted-system/kernel-modules/lib/modules/6.1.61/kernel/drivers/xen/xen-privcmd.ko.xz
execve("/run/current-system/sw/bin/insmod", ["insmod", "/run/booted-system/kernel-module"...], 0x7ffd6aa3fbe8 /* 41 vars */) = 0
brk(NULL)                               = 0x22d1000
...
newfstatat(AT_FDCWD, "/run/booted-system/kernel-modules/lib/modules/6.1.61/kernel/drivers/xen/xen-privcmd.ko.xz", {st_mode=S_IFREG|0444, st_size=8372, ...}, 0) = 0
openat(AT_FDCWD, "/run/booted-system/kernel-modules/lib/modules/6.1.61/kernel/drivers/xen/xen-privcmd.ko.xz", O_RDONLY|O_CLOEXEC) = 3
read(3, "\3757zXZ\0", 6)                = 6
lseek(3, 0, SEEK_SET)                   = 0
read(3, "\3757zXZ\0\0\4\346\326\264F\2\0!\1\22\0\0\0#\270\207,\340\2147 s]\0?"..., 8192) = 8192
mmap(NULL, 2101248, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f0619ae6000
read(3, "\252s\316\331=\365\366\340\307\37\2602I\177\30\274Z\332\275\3303\222\372\341\276r\3l\2110\336\307"..., 8192) = 180
read(3, "", 8192)                       = 0
munmap(0x7f0619ae6000, 2101248)         = 0
init_module(0x22dd000, 35896, "")       = -1 ENODEV (No such device)
write(2, "insmod: ERROR: could not insert "..., 128insmod: ERROR: could not insert module /run/booted-system/kernel-modules/lib/modules/6.1.61/kernel/drivers/xen/xen-privcmd.ko.xz) = 128
write(2, ": No such device\n", 17: No such device
)      = 17
close(3)                                = 0
exit_group(1)                           = ?
+++ exited with 1 +++
```

Nothing added to `dmesg`.
