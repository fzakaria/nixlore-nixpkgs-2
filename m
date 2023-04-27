From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: tighten platform flags special-case for aarch64-darwin
Date: Thu, 27 Apr 2023 21:53:29 +0000
Message-ID: <225328.rc1179714676@nixpkgs.nixlore.dev>
In-Reply-To: <225328.patch.c10a195ab1b5@nixpkgs.nixlore.dev>
References: <225328@nixpkgs.nixlore.dev> <225328.patch.c10a195ab1b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225328#discussion_r1179714676
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/platform-flags.nix b/pkgs/development/compilers/gcc/common/platform-flags.nix
> @@ -3,10 +3,13 @@
>  let
>    gcc = targetPlatform.gcc or {};
>    p =  gcc
> +  isAarch64Darwin = targetPlatform.isDarwin && targetPlatform.isAarch64;

You probably need to move it out of the middle of `p` expression (1 line above or below) as eval fails as:

```
       error: syntax error, unexpected '=', expecting ';'

       at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-4/pkgs/development/compilers/gcc/common/platform-flags.nix:6:19:

            5|   p =  gcc
            6|   isAarch64Darwin = targetPlatform.isDarwin && targetPlatform.isAarch64;
             |                   ^
```
