From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] express #208478 as assertions
Date: Fri, 13 Jan 2023 22:03:11 +0000
Message-ID: <210019.c1382441179@nixpkgs.nixlore.dev>
In-Reply-To: <210019@nixpkgs.nixlore.dev>
References: <210019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210019#issuecomment-1382441179
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It probably depends on how one looks at the stage's description. If stage's description says "resulting stage1 stdenv: binutils from nixpkgs" it can mean 2 things:
1. this `stdenv` is constructed with rebuilt `binutils` in `stdenv.cc.bintools` (`n`)
2. this stage provides a rebuilt  by current `stdenv` `binutils` (or `binutils-unwrapped`) attribute for future use in next `stdenv.cc.bintools` (`n+1`)

I think I used `1.` definition as I validated it by checking `stdenv -> $pkg` arrow. But might have mixed up with `2.` as well.

Just to trace through one example: if we pick `bootsrrap-stage2` it says `resulting stage2 stdenv: binutils: from nixpkgs`.

Checking:

```
# making sure it's stage2:
$ nix-instantiate -A stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv
/nix/store/p95wb46d5bwzc9g0sr2i4dli5m9fsmmk-bootstrap-stage2-stdenv-linux.drv

$ nix-store --query --graph $(nix-instantiate -A stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv) | grep 'stdenv.* -> .*binutils-2.39.drv'
"v14npkxf15hrzzl0a79dqvj5mzcvdc49-bootstrap-stage1-stdenv-linux.drv" -> "psjzwzbiawhg02h2by803micrd6n2y2m-binutils-2.39.drv" [color = "black"];
```

I think that checks out fine: `stage2` itself pulls in new `binutils` here. If we validate `bootstrap-stage1` `stdenv` closure it will not be there. Looks OK.
