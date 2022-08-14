From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: 2.38 -> 2.39
Date: Sun, 14 Aug 2022 09:46:06 +0000
Message-ID: <185297.c1214322576@nixpkgs.nixlore.dev>
In-Reply-To: <185297@nixpkgs.nixlore.dev>
References: <185297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185297#issuecomment-1214322576
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] bpftool: https://github.com/NixOS/nixpkgs/pull/188122

Same failure as `perf`, se will need to apply patch to the kernel itself, not the individual tools.

```
error: builder for '/nix/store/gy683d4gdhz6ids9y3ig3a8yqf6m64xn-bpftools-5.19.drv' failed with exit code 2;
       last 10 log lines:
       >   472 | extern void init_disassemble_info (struct disassemble_info *dinfo, void *stream,
       >       |             ^~~~~~~~~~~~~~~~~~~~~
       > jit_disasm.c:105:17: error: too few arguments to function 'init_disassemble_info'
       >   105 |                 init_disassemble_info(&info, stdout,
       >       |                 ^~~~~~~~~~~~~~~~~~~~~
       > /nix/store/gziacflg8p7xd3p65rafwqvfni9j03n3-libopcodes-2.39-dev/include/dis-asm.h:472:13: note: declared here
       >   472 | extern void init_disassemble_info (struct disassemble_info *dinfo, void *stream,
       >       |             ^~~~~~~~~~~~~~~~~~~~~
       > make[1]: *** [Makefile:222: jit_disasm.o] Error 1 shuffle=1660469830
       > make: *** [Makefile:110: bpftool] Error 2 shuffle=1660469830
       For full logs, run 'nix log /nix/store/gy683d4gdhz6ids9y3ig3a8yqf6m64xn-bpftools-5.19.drv'.
```
