From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] virtualbox: fix audio driver loading
Date: Sat, 28 Aug 2021 18:31:45 +0000
Message-ID: <136048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136048
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #123851

patch by @jcumming

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Note: I couldn't run the tests because the build for `VirtualBox-GuestAdditions-6.1.26-5.10.60` fails with:
```
  CC [M]  /build/install/src/vboxguest-6.1.26/vboxguest/common/math/gcc/qdivrem.o
In file included from /build/install/src/vboxguest-6.1.26/vboxguest/combined-os-specific.c:30:
/build/install/src/vboxguest-6.1.26/vboxguest/r0drv/linux/alloc-r0drv-linux.c: In function 'rtR0MemAllocEx':
/build/install/src/vboxguest-6.1.26/vboxguest/r0drv/linux/alloc-r0drv-linux.c:272:27: error: too many arguments to function '__vmalloc'
  272 |         pHdr = (PRTMEMHDR)__vmalloc(cb + sizeof(*pHdr), GFP_KERNEL | __GFP_HIGHMEM | __GFP_NOWARN, MY_PAGE_KERNEL_EXEC);
      |                           ^~~~~~~~~
In file included from /nix/store/iqv8g1m0xl18hc26cq0ik8kgqdfvzxxm-linux-5.10.60-dev/lib/modules/5.10.60/source/include/asm-generic/io.h:911,
                 from /nix/store/iqv8g1m0xl18hc26cq0ik8kgqdfvzxxm-linux-5.10.60-dev/lib/modules/5.10.60/source/arch/x86/include/asm/io.h:375,
                 from /nix/store/iqv8g1m0xl18hc26cq0ik8kgqdfvzxxm-linux-5.10.60-dev/lib/modules/5.10.60/source/include/linux/io.h:13,
                 from /nix/store/iqv8g1m0xl18hc26cq0ik8kgqdfvzxxm-linux-5.10.60-dev/lib/modules/5.10.60/source/include/linux/pci.h:39,
                 from /build/install/src/vboxguest-6.1.26/vboxguest/r0drv/linux/the-linux-kernel.h:135,
                 from /build/install/src/vboxguest-6.1.26/vboxguest/combined-os-specific.c:28:
/nix/store/iqv8g1m0xl18hc26cq0ik8kgqdfvzxxm-linux-5.10.60-dev/lib/modules/5.10.60/source/include/linux/vmalloc.h:107:14: note: declared here
  107 | extern void *__vmalloc(unsigned long size, gfp_t gfp_mask);
      |              ^~~~~~~~~
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/136048
base-commit: 5a9b69e7fa275ec1c8878fd0c46fa9808a47fc7b
