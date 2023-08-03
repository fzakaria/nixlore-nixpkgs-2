From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes for pkgsLLVM with llvmPackages_{15,16,git}
Date: Thu, 03 Aug 2023 10:29:46 +0000
Message-ID: <246577.c1663737989@nixpkgs.nixlore.dev>
In-Reply-To: <246577@nixpkgs.nixlore.dev>
References: <246577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246577#issuecomment-1663737989
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The exact error I'm getting from clang by the way is:
```
error: call to undeclared function '<function name here>'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
```
I found discussion on the LLVM forum from Sept/Oct 2022 started by mgorny how it broke Gentoo here:
https://discourse.llvm.org/t/configure-script-breakage-with-the-new-werror-implicit-function-declaration/65213

The change originally landed in 15.0.0 but was reverted in 15.0.1 and relanded in 16.

mgorny posts about package breakage frequency:

https://discourse.llvm.org/t/configure-script-breakage-with-the-new-werror-implicit-function-declaration/65213/69

(~4% of packages broken on Gentoo)

It's a bit of a grim situation. Ideally nixpkgs wouldn't put a hack in the compiler, but on the other hand, it's not great to have to hack a large number of packages on a temporary-ish basis either. I don't know if there is precedent about that here.
