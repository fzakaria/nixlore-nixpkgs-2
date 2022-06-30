From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtc: fix static building on aarch64
Date: Thu, 30 Jun 2022 09:13:56 +0000
Message-ID: <174266.c1170970264@nixpkgs.nixlore.dev>
In-Reply-To: <174266@nixpkgs.nixlore.dev>
References: <174266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174266#issuecomment-1170970264
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I just attempted a static build on Nixpkgs master, on x86_64, now that this is merged and got this:

```
error: builder for '/nix/store/zc3mq0bshnz8ga1jydynbna4zgz427j9-dtc-static-x86_64-unknown-linux-musl-1.6.1.drv' failed with exit code 2;
       last 10 log lines:
       >      LD fdtget
       >      CC fdtput.o
       >    LD fdtput
       >      CC fdtoverlay.o
       >        LD fdtoverlay
       >          LD libfdt/libfdt-1.6.1.so
       > /nix/store/57mlf0zidj36xx7ikfln9km5ymzgxv1z-x86_64-unknown-linux-musl-binutils-2.38/bin/x86_64-unknown-linux-musl-ld: /nix/store/jnin5hhg78y0cww1ima7d8l9xdh74s71-x86_64-unknown-linux-musl-stage-final-gcc-11.3.0/lib/gcc/x86_64-unknown-linux-musl/11.3.0/crtbeginT.o: relocation R_X86_64_32 against hidden symbol `__TMC_END__' can not be used when making a shared object
       > /nix/store/57mlf0zidj36xx7ikfln9km5ymzgxv1z-x86_64-unknown-linux-musl-binutils-2.38/bin/x86_64-unknown-linux-musl-ld: failed to set dynamic section sizes: bad value
       > collect2: error: ld returned 1 exit status
       > make: *** [Makefile:216: libfdt/libfdt-1.6.1.so] Error 1
       For full logs, run 'nix log /nix/store/zc3mq0bshnz8ga1jydynbna4zgz427j9-dtc-static-x86_64-unknown-linux-musl-1.6.1.drv'.
```

Maybe something else changed in the meantime that broke it?
