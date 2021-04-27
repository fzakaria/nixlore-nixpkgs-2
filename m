From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp: 3.0.0 -> 4.0.0
Date: Tue, 27 Apr 2021 15:12:45 +0000
Message-ID: <120854.c827688013@nixpkgs.nixlore.dev>
In-Reply-To: <120854@nixpkgs.nixlore.dev>
References: <120854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120854#issuecomment-827688013
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on darwin:
```
/tmp/nix-build-xsimd-7.5.0.drv-0/source/include/xsimd/types/xsimd_scalar.hpp:412:9: error: use of undeclared identifier '__sincosf'; did you mea
n 'sincos'?
        __sincosf(val, &s, &c);
        ^~~~~~~~~
        sincos
/tmp/nix-build-xsimd-7.5.0.drv-0/source/include/xsimd/types/xsimd_scalar.hpp:409:17: note: 'sincos' declared here
    inline void sincos(float val, float&s, float& c)
                ^
/tmp/nix-build-xsimd-7.5.0.drv-0/source/include/xsimd/types/xsimd_scalar.hpp:412:24: error: non-const lvalue reference to type 'float' cannot bi
nd to a temporary of type 'float *'
        __sincosf(val, &s, &c);
                       ^~
/tmp/nix-build-xsimd-7.5.0.drv-0/source/include/xsimd/types/xsimd_scalar.hpp:409:41: note: passing argument to parameter 's' here
    inline void sincos(float val, float&s, float& c)
                                        ^
```
