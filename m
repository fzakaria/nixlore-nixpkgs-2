From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] a52dec: fix build on aarch64-darwin
Date: Tue, 05 Jul 2022 06:23:00 +0000
Message-ID: <180194.rc913424841@nixpkgs.nixlore.dev>
In-Reply-To: <180194.patch.a53c70b65de5@nixpkgs.nixlore.dev>
References: <180194@nixpkgs.nixlore.dev> <180194.patch.a53c70b65de5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180194#discussion_r913424841
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/a52dec/default.nix b/pkgs/development/libraries/a52dec/default.nix
> @@ -13,6 +13,10 @@ stdenv.mkDerivation rec {
>      "--enable-shared"
>    ];
>  
> +  NIX_CFLAGS_COMPILE = lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [
> +    "-std=gnu89"

If I understand the error correctly it stems from the fact that `inline` gets replaced for `__attribute__ ((__always_inline__))`: it replaces a keyword for attribute annotation. I would say it's a bug to lose a keyword.

I think we can do a workaround of setting the cache value to `ac_cv_c_inline=yes`, say via:

```nix
  configureFlags = [
    "--enable-shared"
    "ac_cv_c_inline=yes"
  ];
```

Can you give it a try and check if it's enough? I would also suggest:
1. applying the fix unconditionally for all targets. Otherwise there is a chance for bug to come back in other forms depending in what `inline` functions are hiding in system headers.
2. adding a comment why the change is needed.
