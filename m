From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia fails to build on macos
Date: Tue, 02 Mar 2021 10:34:19 +0000
Message-ID: <114766.c788806395@nixpkgs.nixlore.dev>
In-Reply-To: <114766@nixpkgs.nixlore.dev>
References: <114766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114766#issuecomment-788806395
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried against HEAD turning off the checks and setting

```
      "USE_SYSTEM_BLAS=0"
```

because I think the blas that comes with macos is probably the wrong thing to use - see this discussion: https://github.com/JuliaLang/LinearAlgebra.jl/issues/521

But this gives me a different build error

```
make: *** [Makefile:60: julia-deps] Error 2
builder for '/nix/store/6adcbvidll19h8i9zwgl8hjn5v8qg6bf-julia-1.5.3.drv' failed with exit code 2
error: build of '/nix/store/6adcbvidll19h8i9zwgl8hjn5v8qg6bf-julia-1.5.3.drv' failed
```
