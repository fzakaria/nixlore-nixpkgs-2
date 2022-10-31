From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crosstool-ng: init at 1.25.0
Date: Mon, 31 Oct 2022 14:42:08 +0000
Message-ID: <198738.c1297193794@nixpkgs.nixlore.dev>
In-Reply-To: <198738@nixpkgs.nixlore.dev>
References: <198738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198738#issuecomment-1297193794
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now we can use crosstool-ng toolchain to build packages easily:

```
$ nix build ".#pkgsCrosstoolNg.powernv.hello"
```

It assumes that `crossSystem.config` equals to the name of the sample of crosstool-ng. This might not be the case, for example `riscv64-none-elf` vs `riscv64-unknown-elf`.

Btw, the toolchain contains gcc, binutils, libc and gdb. It would be better to split them into different derivations. And it currently only overrides cc, so some packages might not build.

TODO: point binutils to crosstool-ng toolchain.
