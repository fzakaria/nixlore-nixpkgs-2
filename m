From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes for pkgsLLVM with llvmPackages_{15,16,git}
Date: Thu, 03 Aug 2023 12:28:22 +0000
Message-ID: <246577.c1663895963@nixpkgs.nixlore.dev>
In-Reply-To: <246577@nixpkgs.nixlore.dev>
References: <246577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246577#issuecomment-1663895963
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The exact error I'm getting from clang by the way is:
>
> ```
> error: call to undeclared function '<function name here>'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
> ```
Invalid function pointer conversions and strict prototypes are the other two big ones I’ve been hitting. There have also been a handful of C++ packages needing fixes because clang 16 defaults to C++17 (which removes the `register` storage class specifier and sometimes wants to use aligned allocations, which is kind of funky on x86_64-darwin due to the SDK).

> I found discussion on the LLVM forum from Sept/Oct 2022 started by mgorny how it broke Gentoo here: https://discourse.llvm.org/t/configure-script-breakage-with-the-new-werror-implicit-function-declaration/65213
>
> The change originally landed in 15.0.0 but was reverted in 15.0.1 and relanded in 16.
>
> mgorny posts about package breakage frequency:
>
> https://discourse.llvm.org/t/configure-script-breakage-with-the-new-werror-implicit-function-declaration/65213/69
>
> (~4% of packages broken on Gentoo)
>
> It's a bit of a grim situation. Ideally nixpkgs wouldn't put a hack in the compiler, but on the other hand, it's not great to have to hack a large number of packages on a temporary-ish basis either. I don't know if there is precedent about that here.

Thanks for the links. When I began working on the clang bump for Darwin, I just started fixing things as they broke. I figured other people would be hitting this problem too (especially now that it looks like Apple will be shipping clang 16 with Xcode 15).  I’m tracking that work in #234710. Obviously one person can’t catch everything, but I hope staging-next is not too much of a mess when the bump is merged.
