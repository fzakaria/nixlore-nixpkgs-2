From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (complicated) GUI applications running through Rosetta segfault
Date: Wed, 08 Feb 2023 09:10:33 +0000
Message-ID: <209242.c1422267094@nixpkgs.nixlore.dev>
In-Reply-To: <209242@nixpkgs.nixlore.dev>
References: <209242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209242#issuecomment-1422267094
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've submitted the following bug report to Apple under FB11984253:

> Hello, I'm trying out Rosetta for Linux in NixOS using UTM.app. I'm running into a segmentation fault inside Rosetta when trying to execute a binary that has an .interp section that's not close to the beginning of the binary. To reproduce the exact binary I'm using, please do the following (I've also attached a copy):
>
> 1. Download and unpack https://static.rust-lang.org/dist/rust-1.66.0-x86_64-unknown-linux-gnu.tar.gz
> 2. cp rust-1.66.0-x86_64-unknown-linux-gnu/cargo/bin/cargo cargo2
> 3. Execute https://github.com/NixOS/patchelf (I'm using version 0.17.2) as follows: patchelf --debug --set-interpreter /lib64/ld-linux-x86-64.so.2 cargo2
> 4. rosetta ./cargo2
>
> Here's what I get when I run strace -i ./cargo2 (note the instruction address is in the rosetta program space):
>
> ```
> strace -i ./cargo2                                               argo
> [0000ffff93ff504c] execve("./cargo2", ["./cargo2"], 0xffffc8c8c658 /* 45 vars */) = 0
> [000080000002306c] openat(AT_FDCWD, "/proc/self/exe", O_RDONLY) = 4
> [0000800000022e04] ioctl(4, _IOC(_IOC_READ, 0x61, 0x22, 0x45), 0xfffff6244340) = 1
> [0000800000022a80] close(4)             = 0
> [0000800000022d6c] gettid()             = 8473
> [0000800000023580] getpid()             = 8473
> [000080000002306c] openat(AT_FDCWD, "/proc/self/maps", O_RDONLY) = 4
> [00008000000230f0] pread64(4, "800000000000-800000022000 r--p 0"..., 4170, 0) = 523
> [0000800000022f64] mmap(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0xffff82348000
> [00008000000230f0] pread64(4, "", 4170, 523) = 0
> [0000800000022a94] close(4)             = 0
> [000080000002306c] openat(AT_FDCWD, "/proc/sys/vm/mmap_min_addr", O_RDONLY) = 4
> [00008000000231cc] read(4, "4096\n", 1023) = 5
> [0000800000022a94] close(4)             = 0
> [00008000000231f8] readlinkat(AT_FDCWD, "/proc/self/fd/3", "/home/nix/cargo2", 4095) = 16
> [00008000000231cc] read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0C\0\0\0\0\0"..., 64) = 64
> [0000800000022f64] mmap(NULL, 792, PROT_READ, MAP_PRIVATE, 3, 0) = 0xffff82347000
> [0000800000022878] --- SIGSEGV {si_signo=SIGSEGV, si_code=SEGV_MAPERR, si_addr=0xffff83bcf000} ---
> [????????????????] +++ killed by SIGSEGV (core dumped) +++
> Segmentation fault (core dumped)
> ```
>
> As you can see it segfaults because it tries to access a value 0x1888000 bytes into the binary while only 792 bytes have been mmapped. This makes sense when you look at the debug log of patchelf:
>
> ```
> patching ELF file 'cargo2'
> replacing section '.interp' with size 28
> this is a dynamic library
> last page is 0xf85000
> first page is 0x0
> needed space is 6472
> shifting new PT_LOAD segment by 9449472 bytes to work around a Linux kernel bug
> rewriting section '.interp' from offset 0x2e0 (size 28) to offset 0x1888000 (size 28)
> rewriting section '.note.ABI-tag' from offset 0x2fc (size 32) to offset 0x1888020 (size 32)
> rewriting section '.dynsym' from offset 0x320 (size 6408) to offset 0x1888040 (size 6408)
> rewriting symbol table section 36
> rewriting symbol table section 41
> writing cargo2
> ```
>
> Running readelf -e cargo2 also provides useful information about the structure of the binary. I've attached its output as cargo2.elf.txt.
>
> This binary was produced using https://github.com/NixOS/patchelf which is a tool that NixOS uses to modify dynamically linked binaries. It moves the .interp section to the back of the binary to safely modify the sections.
>
> Using UTM Version 4.1.5 (74)
>
> Output of /run/rosetta/rosetta:
>
> ```
> Usage: rosetta <x86_64 ELF to run>
> 
> Optional environment variables:
> ROSETTA_DEBUGSERVER_PORT    wait for a debugger connection on given port
> 
> version: Rosetta-289.7
> ```
>
> ```
> uname -a
> Linux nixos-builder 5.15.89 #1-NixOS SMP Wed Jan 18 10:48:59 UTC 2023 aarch64 GNU/Linux
> ```
>
> Some discussion is also at the following GitHub issue: https://github.com/NixOS/nixpkgs/issues/209242
