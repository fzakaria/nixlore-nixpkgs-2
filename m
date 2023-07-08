From: "SaltyKitkat" <SaltyKitkat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Linux kernel cannot be linked with the wrapped lld
Date: Sat, 08 Jul 2023 10:07:18 +0000
Message-ID: <242244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242244
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Since upstream kernel already support built with llvm toolchains(clang, lld, ...), I also expect this will work on NixOS. However, It seems that link the kernel with wrapped lld would fail:
```
ld.lld: error: section .bsdata file range overlaps with .header
>>> .bsdata range is [0x1092, 0x122B]
>>> .header range is [0x11EF, 0x126B]

ld.lld: error: section .bsdata virtual address range overlaps with .header
>>> .bsdata range is [0x92, 0x22B]
>>> .header range is [0x1EF, 0x26B]

ld.lld: error: section .bsdata load address range overlaps with .header
>>> .bsdata range is [0x92, 0x22B]
>>> .header range is [0x1EF, 0x26B]
make[1]: *** [/nix/store/rrs90d2s51c5wmpj613l88ghvm1mf478-linux-6.4.2-dev/lib/modules/6.4.2/source/arch/x86/boot/Makefile:109: arch/x86/boot/setup.elf] Error 1
make: *** [/nix/store/rrs90d2s51c5wmpj613l88ghvm1mf478-linux-6.4.2-dev/lib/modules/6.4.2/source/arch/x86/Makefile:283: bzImage] Error 2
make: *** Waiting for unfinished jobs....
```
### Steps To Reproduce
[This](https://gist.github.com/SaltyKitkat/e1bf2b1a637a688a302dbf047f9aa576) is my kernel config to reproduce this error.

### Expected behavior
kernel built and linked successfully with llvm toolchains.

### Notify maintainers

I don't know who is the maintainer of bintools wrapper and lld wrapper.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.2, NixOS, 23.11 (Tapir), 23.11.20230706.3c74875`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - nixpkgs: `/nix/store/b6028bvfc4fvg8qvlqvvj4ldqwalc9cs-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/242244
