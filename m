From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: 2.38 -> 2.39
Date: Sat, 06 Aug 2022 06:10:25 +0000
Message-ID: <185297.c1207157135@nixpkgs.nixlore.dev>
In-Reply-To: <185297@nixpkgs.nixlore.dev>
References: <185297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185297#issuecomment-1207157135
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More failures:

- [x] systemd: https://github.com/NixOS/nixpkgs/pull/186069
  - [x] https://github.com/systemd/systemd/issues/24226
- [x] gnu-efi: https://github.com/NixOS/nixpkgs/pull/185680
  - [x] https://sourceforge.net/p/gnu-efi/patches/85/

Fails to build EFI images (due to `gnu-efi` deficiency). Not sure yet if the failure is intended or it's a warning-as-error bug:

```
FAILED: src/boot/efi/linuxx64.elf.stub
/nix/store/vq7x24g13zpqglpazlx3k574l74cnhl5-gcc-wrapper-13.0.0/bin/gcc -o src/boot/efi/linuxx64.elf.stub -Wno-format-signedness -Wno-missing-field-initializers -Wno-unused-parameter -Wdate-time -Wendif-labels -Werror=format=2 -Werror=implicit-function-declaration -Werror=incompatible-pointer-types -Werror=int-conversion -Werror=overflow -Werror=override-init -Werror=return-type -Werror=shift-count-overflow -Werror=shift-overflow=2 -Werror=undef -Wfloat-equal -Wimplicit-fallthrough=5 -Winit-self -Wlogical-op -Wmissing-include-dirs -Wmissing-noreturn -Wnested-externs -Wold-style-definition -Wpointer-arith -Wredundant-decls -Wshadow -Wstrict-aliasing=2 -Wstrict-prototypes -Wsuggest-attribute=noreturn -Wunused-function -Wwrite-strings -Wno-unused-result -fno-stack-protector -fno-strict-aliasing -fpic -fwide-exec-charset=UCS2 -Wall -Wextra -Wsign-compare -nostdlib -std=gnu11 -ffreestanding -fshort-wchar -fvisibility=hidden -isystem /nix/store/0am9hs6bvh3id3g3n3fhyynznfcqnfwd-gnu-efi-3.0.14/include/efi -isystem /nix/store/0am9hs6bvh3id3g3n3fhyynznfcqnfwd-gnu-efi-3.0.14/include/efi/x86_64 -I /build/source/src/fundamental -DSD_BOOT -DGNU_EFI_USE_MS_ABI -include src/boot/efi/efi_config.h -include version.h -mno-red-zone -mno-sse -mno-mmx -fuse-ld=bfd -L /nix/store/0am9hs6bvh3id3g3n3fhyynznfcqnfwd-gnu-efi-3.0.14/lib -nostdlib -T /nix/store/0am9hs6bvh3id3g3n3fhyynznfcqnfwd-gnu-efi-3.0.14/lib/elf_x86_64_efi.lds -Wl,--build-id=sha1 -Wl,--fatal-warnings -Wl,--no-undefined -Wl,--warn-common -Wl,-Bsymbolic -z nocombreloc /nix/store/0am9hs6bvh3id3g3n3fhyynznfcqnfwd-gnu-efi-3.0.14/lib/crt0-efi-x86_64.o -pie -Wl,--no-dynamic-linker src/boot/efi/bootspec-fundamental.c.o src/boot/efi/efivars-fundamental.c.o src/boot/efi/sha256.c.o src/boot/efi/string-util-fundamental.c.o src/boot/efi/assert.c.o src/boot/efi/devicetree.c.o src/boot/efi/disk.c.o src/boot/efi/graphics.c.o src/boot/efi/measure.c.o src/boot/efi/pe.c.o src/boot/efi/secure-boot.c.o src/boot/efi/ticks.c.o src/boot/efi/util.c.o src/boot/efi/cpio.c.o src/boot/efi/initrd.c.o src/boot/efi/splash.c.o src/boot/efi/stub.c.o src/boot/efi/linux_x86.c.o -lefi -lgnuefi -lgcc
/nix/store/s2lxn7xgyf7crhny8afl4chq7111n9kv-binutils-2.39/bin/ld.bfd: warning: /nix/store/0am9hs6bvh3id3g3n3fhyynznfcqnfwd-gnu-efi-3.0.14/lib/crt0-efi-x86_64.o: missing .note.GNU-stack section implies executable stack
/nix/store/s2lxn7xgyf7crhny8afl4chq7111n9kv-binutils-2.39/bin/ld.bfd: NOTE: This behaviour is deprecated and will be removed in a future version of the linker
collect2: error: ld returned 1 exit status
```

UPDATE: due to `-Wl,--fatal-warnings`.
