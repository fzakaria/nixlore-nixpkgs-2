From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mips64-linux: declare it an n32 ABI target
Date: Tue, 20 Jun 2023 22:14:06 +0000
Message-ID: <237815.c1599643549@nixpkgs.nixlore.dev>
In-Reply-To: <237815@nixpkgs.nixlore.dev>
References: <237815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237815#issuecomment-1599643549
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the risk of stating the obvious `mips64-linux` (and `mips64el-linux`) is already an ...:

```
# in nixpkgs.git adjusted to use `gcc-13`:

$ nix build -f. re2c --argstr crossSystem mips64-linux re2c && file result/bin/re2c; nix build -f. re2c --argstr crossSystem mips64el-linux re2c && file result/bin/re2c
result/bin/re2c: ELF 32-bit MSB executable, MIPS, N32 MIPS-III version 1 (SYSV), dynamically linked, interpreter /nix/store/0m8xmj5xamldxf3rxvpf2cdx2j3idpv3-glibc-mips64-unknown-linux-gnu-2.37-8/lib/ld.so.1, for GNU/Linux 3.10.0, not stripped
result/bin/re2c: ELF 32-bit LSB executable, MIPS, N32 MIPS-III version 1 (SYSV), dynamically linked, interpreter /nix/store/nb5jwa0xy04rfz78arwg2mla7xhfv493-glibc-mips64el-unknown-linux-gnu-2.37-8/lib/ld.so.1, for GNU/Linux 3.10.0, not stripped
```

...  `n32` ABI in `nixpkgs` on `gcc`.

AFAIU the change did not alter this fact and only exposed it to the packages so they would enable the usual `n32`-specific workarounds. It would be nice if predicate did not lie at least for these `mips64-unknown-linux-gnu` / `mips64el-unknown-linux-gnu` cases.
