From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iproute2: Dont hardcode gcc
Date: Mon, 11 Sep 2023 22:18:53 +0000
Message-ID: <252682.c1714661165@nixpkgs.nixlore.dev>
In-Reply-To: <252682@nixpkgs.nixlore.dev>
References: <252682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252682#issuecomment-1714661165
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems to have broken cross:
> 
> ```
> aarch64-unknown-linux-gnu-gcc  -I../include -o maketable maketable.c -lm
> aarch64-unknown-linux-gnu-gcc  -I../include -o normal normal.c -lm
> aarch64-unknown-linux-gnu-gcc  -I../include -o pareto pareto.c -lm
> aarch64-unknown-linux-gnu-gcc  -I../include -o paretonormal paretonormal.c -lm
> ./normal > normal.dist
> ./pareto > pareto.dist
> /nix/store/vqvj60h076bhqj6977caz0pfxs6543nb-bash-5.2-p15/bin/bash: line 1: ./normal: cannot execute binary file: Exec format error
> make[1]: *** [Makefile:17: normal.dist] Error 126
> make[1]: *** Waiting for unfinished jobs....
> /nix/store/vqvj60h076bhqj6977caz0pfxs6543nb-bash-5.2-p15/bin/bash: line 1: ./pareto: cannot execute binary file: Exec format error
> make[1]: *** [Makefile:17: pareto.dist] Error 126
> make: *** [Makefile:76: all] Error 2
> ```

both
```
pkgsCross.aarch64-multiplatform.kexec-tools
pkgsCross.aarch64-multiplatform.iproute2
```
build (no binfmt)
