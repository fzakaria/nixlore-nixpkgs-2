From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bpftools: add enableDebugger, set to false on Power64
Date: Fri, 23 Sep 2022 21:23:33 +0000
Message-ID: <192670.patch.f95766d92529@nixpkgs.nixlore.dev>
In-Reply-To: <192670@nixpkgs.nixlore.dev>
References: <192670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192670/commits/f95766d92529888b50ed6ab4c2b9d7bbe820735a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bpftools` is needed by `systemd`, but `bpf_dbg` is not.  Currently `bpf_dbg`
fails to build with the error message below.  Nothing else in the NixOS ISO
needs `bpf_dbg`, so until I can track down the root cause it's easier to simply
disable that build target.

```
error: builder for '/nix/store/daq740s0f31akfv12p828fv3ri01mv4p-bpftools-5.19.8.drv' failed with exit code 2;
       last 10 log lines:
       > gcc -Wall -O2 -D__EXPORTED_HEADERS__ -I/build/linux-5.19.8/tools/include/uapi -I/build/linux-5.19.8/tools/include -DDISASM_FOUR_ARGS_SIGNATURE -o bpf_asm bpf_asm.o bpf_exp.yacc.o bpf_exp.lex.o
       > gcc -Wall -O2 -D__EXPORTED_HEADERS__ -I/build/linux-5.19.8/tools/include/uapi -I/build/linux-5.19.8/tools/include -DDISASM_FOUR_ARGS_SIGNATURE -c -o bpf_dbg.o /build/linux-5.19.8/tools/bpf/bpf_dbg.c
       > In file included from /nix/store/kmpmsx894r939p7wbr6d3g3lfzm41i56-glibc-2.35-163-dev/include/asm/sigcontext.h:14,
       >                  from /nix/store/kmpmsx894r939p7wbr6d3g3lfzm41i56-glibc-2.35-163-dev/include/bits/sigcontext.h:30,
       >                  from /nix/store/kmpmsx894r939p7wbr6d3g3lfzm41i56-glibc-2.35-163-dev/include/signal.h:301,
       >                  from /build/linux-5.19.8/tools/bpf/bpf_dbg.c:51:
       > /nix/store/kmpmsx894r939p7wbr6d3g3lfzm41i56-glibc-2.35-163-dev/include/asm/elf.h:160:9: error: unknown type name '__vector128'
       >   160 | typedef __vector128 elf_vrreg_t;
       >       |         ^~~~~~~~~~~
       > make: *** [Makefile:67: bpf_dbg.o] Error 1
       For full logs, run 'nix log /nix/store/daq740s0f31akfv12p828fv3ri01mv4p-bpftools-5.19.8.drv'.
```
---
 pkgs/os-specific/linux/bpftools/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/bpftools/default.nix b/pkgs/os-specific/linux/bpftools/default.nix
index 640ab5f76a96..779dd80a7cf5 100644
--- a/pkgs/os-specific/linux/bpftools/default.nix
+++ b/pkgs/os-specific/linux/bpftools/default.nix
@@ -4,6 +4,7 @@
 , elfutils, readline
 , zlib
 , python3, bison, flex
+, enableDebugger ? !stdenv.hostPlatform.isPower64  # fails with unknown type name '__vector128'
 }:
 
 stdenv.mkDerivation rec {
@@ -31,11 +32,13 @@ stdenv.mkDerivation rec {
       --replace '/sbin'      '/bin'
   '';
 
-  buildFlags = [ "bpftool" "bpf_asm" "bpf_dbg" ];
+  buildFlags = [ "bpftool" "bpf_asm" ] ++
+               lib.optionals enableDebugger [ "bpf_dbg" ];
 
   installPhase = ''
     make -C bpftool install
     install -Dm755 -t $out/bin bpf_asm
+  '' + lib.optionalString enableDebugger ''
     install -Dm755 -t $out/bin bpf_dbg
   '';
 
