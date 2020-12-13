From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] autoPatchelfHook: optimize performance; better error handling
Date: Sun, 13 Dec 2020 04:38:05 +0000
Message-ID: <101142.c743948255@nixpkgs.nixlore.dev>
In-Reply-To: <101142@nixpkgs.nixlore.dev>
References: <101142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101142#issuecomment-743948255
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this crash with androidenv. Running with set -x, it seems like I get a failure when patching `mksdcard`:

```
++ isELF ./mksdcard
++ local fn=./mksdcard
++ local fd
++ local magic
++ exec
++ read -r -n 4 -u 11 magic
++ exec
++ '[' $'\177ELF' = $'\177ELF' ']'
++ return 0
+++ LANG=C
+++ readelf -l ./mksdcard
++ segmentHeaders='
Elf file type is EXEC (Executable file)
Entry point 0x8048640
There are 9 program headers, starting at offset 52

Program Headers:
  Type           Offset   VirtAddr   PhysAddr   FileSiz MemSiz  Flg Align
  PHDR           0x000034 0x08048034 0x08048034 0x00120 0x00120 R E 0x4
  INTERP         0x000154 0x08048154 0x08048154 0x00013 0x00013 R   0x1
      [Requesting program interpreter: /lib/ld-linux.so.2]
  LOAD           0x000000 0x08048000 0x08048000 0x01ba0 0x01ba0 R E 0x1000
  LOAD           0x001f0c 0x0804af0c 0x0804af0c 0x0013c 0x40974 RW  0x1000
  DYNAMIC        0x001f20 0x0804af20 0x0804af20 0x000d0 0x000d0 RW  0x4
  NOTE           0x000168 0x08048168 0x08048168 0x00044 0x00044 R   0x4
  GNU_EH_FRAME   0x001934 0x08049934 0x08049934 0x00074 0x00074 R   0x4
  GNU_STACK      0x000000 0x00000000 0x00000000 0x00000 0x00000 RW  0x4
  GNU_RELRO      0x001f0c 0x0804af0c 0x0804af0c 0x000f4 0x000f4 R   0x1

 Section to Segment mapping:
  Segment Sections...
   00
   01     .interp
   02     .interp .note.ABI-tag .note.gnu.build-id .gnu.hash .dynsym .dynstr .gnu.version .gnu.version_r .rel.dyn .rel.plt .init .plt .text .fini .rodata .eh_frame_hdr .eh_frame
   03     .ctors .dtors .jcr .dynamic .got .got.plt .data .bss
   04     .dynamic
   05     .note.ABI-tag .note.gnu.build-id
   06     .eh_frame_hdr
   07
   08     .ctors .dtors .jcr .dynamic .got '
+++ echo '
Elf file type is EXEC (Executable file)
Entry point 0x8048640
There are 9 program headers, starting at offset 52

Program Headers:
  Type           Offset   VirtAddr   PhysAddr   FileSiz MemSiz  Flg Align
  PHDR           0x000034 0x08048034 0x08048034 0x00120 0x00120 R E 0x4
  INTERP         0x000154 0x08048154 0x08048154 0x00013 0x00013 R   0x1
      [Requesting program interpreter: /lib/ld-linux.so.2]
  LOAD           0x000000 0x08048000 0x08048000 0x01ba0 0x01ba0 R E 0x1000
  LOAD           0x001f0c 0x0804af0c 0x0804af0c 0x0013c 0x40974 RW  0x1000
  DYNAMIC        0x001f20 0x0804af20 0x0804af20 0x000d0 0x000d0 RW  0x4
  NOTE           0x000168 0x08048168 0x08048168 0x00044 0x00044 R   0x4
  GNU_EH_FRAME   0x001934 0x08049934 0x08049934 0x00074 0x00074 R   0x4
  GNU_STACK      0x000000 0x00000000 0x00000000 0x00000 0x00000 RW  0x4
  GNU_RELRO      0x001f0c 0x0804af0c 0x0804af0c 0x000f4 0x000f4 R   0x1

 Section to Segment mapping:
  Segment Sections...
   00
   01     .interp
   02     .interp .note.ABI-tag .note.gnu.build-id .gnu.hash .dynsym .dynstr .gnu.version .gnu.version_r .rel.dyn .rel.plt .init .plt .text .fini .rodata .eh_frame_hdr .eh_frame
   03     .ctors .dtors .jcr .dynamic .got .got.plt .data .bss
   04     .dynamic
   05     .note.ABI-tag .note.gnu.build-id
   06     .eh_frame_hdr
   07
   08     .ctors .dtors .jcr .dynamic .got '
+++ grep '^Program Headers:'
++ '[' -n 'Program Headers:' ']'
++ isExecutable ./mksdcard
+++ LANG=C
+++ readelf -h -l ./mksdcard
+++ grep '^ *Type: *EXEC\>\|^ *INTERP\>'
++ isExeResult='  Type:                              EXEC (Executable file)
  INTERP         0x000154 0x08048154 0x08048154 0x00013 0x00013 R   0x1'
++ '[' -n '  Type:                              EXEC (Executable file)
  INTERP         0x000154 0x08048154 0x08048154 0x00013 0x00013 R   0x1' ']'
+++ echo '
Elf file type is EXEC (Executable file)
Entry point 0x8048640
There are 9 program headers, starting at offset 52

Program Headers:
  Type           Offset   VirtAddr   PhysAddr   FileSiz MemSiz  Flg Align
  PHDR           0x000034 0x08048034 0x08048034 0x00120 0x00120 R E 0x4
  INTERP         0x000154 0x08048154 0x08048154 0x00013 0x00013 R   0x1
      [Requesting program interpreter: /lib/ld-linux.so.2]
  LOAD           0x000000 0x08048000 0x08048000 0x01ba0 0x01ba0 R E 0x1000
  LOAD           0x001f0c 0x0804af0c 0x0804af0c 0x0013c 0x40974 RW  0x1000
  DYNAMIC        0x001f20 0x0804af20 0x0804af20 0x000d0 0x000d0 RW  0x4
  NOTE           0x000168 0x08048168 0x08048168 0x00044 0x00044 R   0x4
  GNU_EH_FRAME   0x001934 0x08049934 0x08049934 0x00074 0x00074 R   0x4
  GNU_STACK      0x000000 0x00000000 0x00000000 0x00000 0x00000 RW  0x4
  GNU_RELRO      0x001f0c 0x0804af0c 0x0804af0c 0x000f4 0x000f4 R   0x1

 Section to Segment mapping:
  Segment Sections...
   00
   01     .interp
   02     .interp .note.ABI-tag .note.gnu.build-id .gnu.hash .dynsym .dynstr .gnu.version .gnu.version_r .rel.dyn .rel.plt .init .plt .text .fini .rodata .eh_frame_hdr .eh_frame
   03     .ctors .dtors .jcr .dynamic .got .got.plt .data .bss
   04     .dynamic
   05     .note.ABI-tag .note.gnu.build-id
   06     .eh_frame_hdr
   07
   08     .ctors .dtors .jcr .dynamic .got '
+++ grep '^ *INTERP\>'
++ '[' -n '  INTERP         0x000154 0x08048154 0x08048154 0x00013 0x00013 R   0x1' ']'
++ patchelf ./mksdcard
++ autoPatchelfFile ./mksdcard
++ local dep rpath= toPatch=./mksdcard
++ local interpreter
++ interpreter=/nix/store/1yvpgm763b3hvg8q4fzpzmflr5674x4j-glibc-2.32-10/lib/ld-linux-x86-64.so.2
++ isExecutable ./mksdcard
+++ LANG=C
+++ readelf -h -l ./mksdcard
+++ grep '^ *Type: *EXEC\>\|^ *INTERP\>'
++ isExeResult='  Type:                              EXEC (Executable file)
  INTERP         0x000154 0x08048154 0x08048154 0x00013 0x00013 R   0x1'
++ '[' -n '  Type:                              EXEC (Executable file)
  INTERP         0x000154 0x08048154 0x08048154 0x00013 0x00013 R   0x1' ']'
++ runPatchelf --set-interpreter /nix/store/1yvpgm763b3hvg8q4fzpzmflr5674x4j-glibc-2.32-10/lib/ld-linux-x86-64.so.2 ./mksdcard
++ patchelf --set-interpreter /nix/store/1yvpgm763b3hvg8q4fzpzmflr5674x4j-glibc-2.32-10/lib/ld-linux-x86-64.so.2 ./mksdcard
++ '[' -n '' ']'
++ echo 'searching for dependencies of ./mksdcard'
searching for dependencies of ./mksdcard
++ runPatchelf --remove-rpath ./mksdcard
++ patchelf --remove-rpath ./mksdcard
++ local missing
+++ ldd ./mksdcard
+++ sed -n -e 's/^[\t ]*\([^ ]\+\) => not found.*/\1/p'
++ missing=
+ exitHandler
+ exitCode=1
+ set +e
+ '[' -n '' ']'
+ ((  1 != 0  ))
+ runHook failureHook
+ local hookName=failureHook
+ shift
+ local 'hooksSlice=failureHooks[@]'
+ local hook
+ for hook in "_callImplicitHook 0 $hookName" ${!hooksSlice+"${!hooksSlice}"}
+ _eval '_callImplicitHook 0 failureHook'
+ declare -F '_callImplicitHook 0 failureHook'
+ eval '_callImplicitHook 0 failureHook'
++ _callImplicitHook 0 failureHook
++ local def=0
++ local hookName=failureHook
++ declare -F failureHook
++ type -p failureHook
++ '[' -n '' ']'
++ return 0
+ return 0
+ '[' -n '' ']'
+ exit 1
error: --- Error --- nix-shell
builder for '/nix/store/bf1jj23rj4mgpc76lvqwmx52r0g3rkyl-androidsdk.drv' failed with exit code 1; last 10 log lines:
  ++ _callImplicitHook 0 failureHook
  ++ local def=0
  ++ local hookName=failureHook
  ++ declare -F failureHook
  ++ type -p failureHook
  ++ '[' -n '' ']'
  ++ return 0
  + return 0
  + '[' -n '' ']'
```
