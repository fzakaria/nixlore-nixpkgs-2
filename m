From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtool: 2.4.6 -> 2.4.7
Date: Thu, 13 Jul 2023 22:23:24 +0000
Message-ID: <167071.c1634992962@nixpkgs.nixlore.dev>
In-Reply-To: <167071@nixpkgs.nixlore.dev>
References: <167071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167071#issuecomment-1634992962
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another fallout from `substituteInPlace libtoolize.in       --replace '#! /usr/bin/env sh' '#!${runtimeShell}'` is present in branches before 6becbd39707fbf8306b35af1828893eec0d03646 where we dropped `help2man` call.

When `help2man` call is still present we call `libtoolize` with wrong `bash` interpreter: `host` one instead of `build` one which causes very strange errors on systems with invalid binfmt entry for `host` registered. One of the ways to trigger it is to register non-existent `binfmt` handler for `riscv64` and build `pkgsCross.riscv64.libtool` from 9af373a61647257d16ae6062cddaa9094d24920c.

The simpler one is to just `grep` `libtoolize` at build:
```
$ nix-build -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/9af373a61647257d16ae6062cddaa9094d24920c.tar.gz --expr "with import <nixpkgs> {}; pkgsCross.riscv64.libtool.overrideAttrs (oa: { preBuild = ''make libtoolize; ! grep -P '#!.*riscv64' libtoolize''; })"
...
building
  GEN      libtoolize
#!/nix/store/b0lbpi22a000jkm7lp7ihi8w463al3ry-bash-5.1-p16-riscv64-unknown-linux-gnu/bin/bash
error: builder for '/nix/store/89cqzdsiqbzx4yng4nrlyd5nzydndr2g-libtool-riscv64-unknown-linux-gnu-2.4.7.drv' failed with exit code 1;
```
In that old 9af373a61647257d16ae6062cddaa9094d24920c `libtool` used freshly built `libtoolize` to generate manpage and failed for some users.

If there is no immediate reason to patch `libtoolize` it might be worth tweaking shebang mangling and defet it to install phase.
