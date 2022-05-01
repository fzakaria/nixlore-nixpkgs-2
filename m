From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: use gcc11 for riscv
Date: Sun, 01 May 2022 05:19:44 +0000
Message-ID: <170991.c1114136943@nixpkgs.nixlore.dev>
In-Reply-To: <170991@nixpkgs.nixlore.dev>
References: <170991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170991#issuecomment-1114136943
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure, don't have aarch64 hardware but I'll request access to the community builder. Would be great to get all our tier 1-3 platforms on the same gcc version.

> To be honest I think the original gcc 10 -> 11 bump should have just changed it to else 11 instead of adding yet another special case.

I was hoping other contributors in other platforms would help with those bumps since there was risk of breakage on platforms I didn't have access to nor would have been able to help with. (mainly tier2, x86_64-darwin and aarch64-{darwin,linux}).

Here is the current RFC0046 tiers 1-3:

> Tier 1
>
> - x86_64-linux, gcc+glibc
> 
> Tier 2
> 
> - aarch64-linux, gcc+glibc
> - x86_64-darwin, clang+Darwin/macOS
>
> Tier 3
>
> - i686-linux, gcc+glibc — ofBorg builds via pkgsi686Linux, binary cache contains wine dependencies
> - armv{6,7,8}*-linux, gcc+glibc
> - armv{6,7,8}*-linux, gcc+glibc, cross-compilation
> - aarch64-linux, gcc+glibc, cross-compilation
> - mipsel-linux, gcc+glibc
> - x86_64-linux, gcc+musl

Need testing/bump to gcc11:

 - aarch64-linux, gcc+glibc 
 - aarch64-linux, gcc+glibc, cross-compilation
 - i686-linux, gcc+glibc
 - armv{6,7,8}*-linux, gcc+glibc
 - armv{6,7,8}*-linux, gcc+glibc, cross-compilation
 - mipsel-linux, gcc+glibc
