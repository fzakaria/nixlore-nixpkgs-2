From: "rgommers" <rgommers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3.pkgs.scipy: 1.10.1 -> 1.11.1 & more
Date: Sun, 30 Jul 2023 13:15:12 +0000
Message-ID: <239969.c1657165132@nixpkgs.nixlore.dev>
In-Reply-To: <239969@nixpkgs.nixlore.dev>
References: <239969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239969#issuecomment-1657165132
X-GitHub-Login: rgommers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe contact upstream?

I'm already paying attention here.

```
In file included from scipy/stats/_stats_pythran.cpp:34:
In file included from /nix/store/97hrm3g9b47ishjflg1nhrp07sfnvijl-python3.10-pythran-0.13.1/lib/python3.10/site-packages/pythran/pythonic/include/numpy/ceil.hpp:8:
In file included from /nix/store/97hrm3g9b47ishjflg1nhrp07sfnvijl-python3.10-pythran-0.13.1/lib/python3.10/site-packages/pythran/xsimd/xsimd.hpp:55:
/nix/store/97hrm3g9b47ishjflg1nhrp07sfnvijl-python3.10-pythran-0.13.1/lib/python3.10/site-packages/pythran/xsimd/arch/xsimd_scalar.hpp:474:16: error: use of undeclared identifier '__exp10f'
        return __exp10f(x);
               ^
/nix/store/97hrm3g9b47ishjflg1nhrp07sfnvijl-python3.10-pythran-0.13.1/lib/python3.10/site-packages/pythran/xsimd/arch/xsimd_scalar.hpp:478:16: error: use of undeclared identifier '__exp10'; did you mean 'exp10'?
        return __exp10(x);
               ^~~~~~~
               exp10
```

It looks like the problem is that `xsimd` is too old:
```
Run-time dependency xsimd found: YES 9.0.1
```
If you upgrade `xsimd` to 11.0 the problem should disappear.
