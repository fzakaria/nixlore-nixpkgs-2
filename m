From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 7zz: cross-compile for mingw
Date: Tue, 21 Feb 2023 15:38:24 +0000
Message-ID: <217472.rc1113237608@nixpkgs.nixlore.dev>
In-Reply-To: <217472.patch.045e8b36db28@nixpkgs.nixlore.dev>
References: <217472@nixpkgs.nixlore.dev> <217472.patch.045e8b36db28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217472#discussion_r1113237608
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/7zz/default.nix b/pkgs/tools/archivers/7zz/default.nix
> @@ -109,7 +121,7 @@ stdenv.mkDerivation rec {
>        # the unRAR compression code is disabled by default
>        lib.optionals enableUnfree [ unfree ];
>      maintainers = with maintainers; [ anna328p peterhoeg jk ];
> -    platforms = platforms.unix;
> +    platforms = platforms.unix ++ platforms.windows;

Thanks for working on this.

One question though. Is `platforms.windows` correct here?

```
nix-repl> lib.platforms.windows
[ "i686-cygwin" "x86_64-cygwin" "x86_64-windows" "i686-windows" ]
```

I don't know much about windows builds but it seems like Cygwin is a bit different to MinGW
Is `"x86_64-cygwin"` actually under `isMinGW`?

```
isCygwin       = { kernel = kernels.windows; abi = abis.cygnus; };
isMinGW        = { kernel = kernels.windows; abi = abis.gnu; };
```
