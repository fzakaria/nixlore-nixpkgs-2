From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gccCrossStageStatic: enable dynamic libraries, rename it
Date: Fri, 14 Jul 2023 06:50:17 +0000
Message-ID: <238154.c1635367465@nixpkgs.nixlore.dev>
In-Reply-To: <238154@nixpkgs.nixlore.dev>
References: <238154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238154#issuecomment-1635367465
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect claims that one of these commits also broke `pkgsCross.m68k.stdenv` in `master`:

```
$ nix build --no-link -f. pkgsCross.m68k.stdenv -L
...
m68k-unknown-linux-gnu-stage-static-gcc> make[1]: Leaving directory '/build/build/m68k-unknown-linux-gnu/libgcc'
m68k-unknown-linux-gnu-stage-static-gcc> Moving /nix/store/8658fc2zsh062ibn1l4vsvsapy4jppkz-m68k-unknown-linux-gnu-stage-static-gcc-12.3.0/m68k-unknown-linux-gnu/lib/libgcc_s.so to /nix/store/sf4g7jbpm502pp8lr2jh0qvxq2wqv0db-m68k-unknown-linux-gnu-stage-static-gcc-12.3.0-lib/m68k-unknown-linux-gnu/lib/libgcc_s.so
m68k-unknown-linux-gnu-stage-static-gcc> Moving /nix/store/8658fc2zsh062ibn1l4vsvsapy4jppkz-m68k-unknown-linux-gnu-stage-static-gcc-12.3.0/m68k-unknown-linux-gnu/lib/libgcc_s.so.2 to /nix/store/sf4g7jbpm502pp8lr2jh0qvxq2wqv0db-m68k-unknown-linux-gnu-stage-static-gcc-12.3.0-lib/m68k-unknown-linux-gnu/lib/libgcc_s.so.2
m68k-unknown-linux-gnu-stage-static-gcc> Removing empty /nix/store/8658fc2zsh062ibn1l4vsvsapy4jppkz-m68k-unknown-linux-gnu-stage-static-gcc-12.3.0/m68k-unknown-linux-gnu/lib/ and (possibly) its parents
m68k-unknown-linux-gnu-stage-static-gcc> /nix/store/qr60k7sz61hvv2baadlfv5qjr8q7vlg6-builder.sh: line 243: type: install_name_tool: not found
m68k-unknown-linux-gnu-stage-static-gcc> preFixupLibGccPhase
m68k-unknown-linux-gnu-stage-static-gcc> mv: cannot stat '/nix/store/sf4g7jbpm502pp8lr2jh0qvxq2wqv0db-m68k-unknown-linux-gnu-stage-static-gcc-12.3.0-lib/m68k-unknown-linux-gnu/lib/libgcc_s.so.1': No such file or directory
```

I think `m68k` defines `libgcc_s.so.2`, not `libgcc_s.so.1`.
