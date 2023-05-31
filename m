From: "gngram" <gngram@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [23.05]Build failure: uboot for riscv
Date: Wed, 31 May 2023 11:06:15 +0000
Message-ID: <235179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235179
X-GitHub-Login: gngram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Compile uboot source ( [polarfire uboot](https://github.com/polarfire-soc/u-boot/tree/mpfs-uboot-2022.01) ) for mpfs-icicle-kit (riscv)

### Build log
```
  AS      arch/riscv/lib/memcpy.o
  AS      arch/riscv/lib/crt0_riscv_efi.o
arch/riscv/cpu/mtrap.S: Assembler messages:
arch/riscv/cpu/mtrap.S:65: Error: unrecognized opcode `csrr a0,scause', extension `zicsr' required
arch/riscv/cpu/mtrap.S:66: Error: unrecognized opcode `csrr a1,sepc', extension `zicsr' required
arch/riscv/cpu/mtrap.S:67: Error: unrecognized opcode `csrr a2,stval', extension `zicsr' required
arch/riscv/cpu/mtrap.S:70: Error: unrecognized opcode `csrw sepc,a0', extension `zicsr' required
  CC      boot/bootm.o
arch/riscv/cpu/start.S: Assembler messages:
arch/riscv/cpu/start.S:65: Error: unrecognized opcode `csrw stvec,t0', extension `zicsr' required
arch/riscv/cpu/start.S:72: Error: unrecognized opcode `csrw sie,zero', extension `zicsr' required
arch/riscv/cpu/start.S:346: Error: unrecognized opcode `csrw stvec,t0', extension `zicsr' required
  CC      arch/riscv/lib/reloc_riscv_efi.o
  CC      cmd/boot.o
  CC      boot/bootm_os.o
  CC      cmd/bootm.o
  AR      cmd/riscv/built-in.o
  CC      common/main.o
make[1]: *** [scripts/Makefile.build:289: arch/riscv/cpu/mtrap.o] Error 1
  CC      cmd/panic.o
make[1]: *** Waiting for unfinished jobs....
make[1]: *** [scripts/Makefile.build:289: arch/riscv/cpu/start.o] Error 1
  CC      cmd/help.o
  CC      boot/pxe_utils.o
  CC      cmd/blk_common.o
  CC      common/init/board_init.o
  CC      boot/image-board.o
  CC      boot/image-fdt.o
  CC      boot/image.o
  CC      cmd/version.o
  CC      common/exports.o
  CC      cmd/source.o
  CC      common/cli_hush.o
  CC      common/autoboot.o
  CC      common/board_f.o
  CC      cmd/bdinfo.o
  CC      boot/image-fit.o
  CC      disk/part.o
  CC      disk/part_dos.o
  CC      disk/part_iso.o
  CC      common/board_r.o
  CC      cmd/blkcache.o
  CC      disk/part_efi.o
  CC      cmd/bootefi.o
arch/riscv/lib/cache.c: Assembler messages:
arch/riscv/lib/cache.c:12: Error: unrecognized opcode `fence.i', extension `zifencei' required
arch/riscv/cpu/cpu.c: Assembler messages:
arch/riscv/cpu/cpu.c:94: Error: unrecognized opcode `csrs sstatus,a5', extension `zicsr' required
arch/riscv/cpu/cpu.c:95: Error: unrecognized opcode `csrw 0x003,0', extension `zicsr' required
  CC      common/board_info.o
make[1]: *** [scripts/Makefile.build:254: arch/riscv/cpu/cpu.o] Error 1
  CC      cmd/booti.o
make[1]: *** [scripts/Makefile.build:253: arch/riscv/lib/cache.o] Error 1
make[1]: *** Waiting for unfinished jobs....
make: *** [Makefile:1810: arch/riscv/cpu] Error 2
make: *** Waiting for unfinished jobs....
  CC      cmd/cpu.o
  CC      cmd/console.o
```

### Additional context

Compilation works fine when we use nixpkgs 22.11.
 ```
     #nixpkgs.url = "github:nixos/nixpkgs/nixos-23.05";
      nixpkgs.url = "github:nixos/nixpkgs/nixos-22.11";

```
The issue is reported only with 23.05. **Some extended riscv instructions are supported in gcc11 or later. So if we configure stdenv to use gcc11, it works fine.**  

With nixos-22.11 I need not to force any gcc version.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/235179
