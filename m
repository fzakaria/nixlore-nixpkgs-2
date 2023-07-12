From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: eliminate build references when cross-compiling
Date: Wed, 12 Jul 2023 11:18:46 +0000
Message-ID: <173952.c1632335284@nixpkgs.nixlore.dev>
In-Reply-To: <173952@nixpkgs.nixlore.dev>
References: <173952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173952#issuecomment-1632335284
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've encountered the issue this PR is trying to fix while trying to cross-compile GHC.

A similar fix is needed for cc-wrapper.

```
$ nix build nixpkgs#pkgsCross.riscv64.gcc -o result-gcc
$ head -n1 result-gcc/bin/gcc
#! /nix/store/51sszqz1d9kpx480scb1vllc00kxlx79-bash-5.2-p15/bin/bash
$ nix run nixpkgs#file -- -L /nix/store/51sszqz1d9kpx480scb1vllc00kxlx79-bash-5.2-p15/bin/bash
/nix/store/51sszqz1d9kpx480scb1vllc00kxlx79-bash-5.2-p15/bin/bash: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/3n58xw4373jp0ljirf06d8077j15pc4j-glibc-2.37-8/lib/ld-linux-x86-64.so.2, BuildID[sha1]=4fa92b70b17d9f0c3f7715fdd952e56cc1efc118, for GNU/Linux 3.10.0, not stripped
```

As shown above, `pkgsCross.riscv64.gcc` produces a cc-wrapper that does not run on riscv64.
