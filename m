From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arpack: 3.7.0 -> 3.8.0
Date: Sat, 27 Mar 2021 09:41:20 +0000
Message-ID: <117685.rc602697093@nixpkgs.nixlore.dev>
In-Reply-To: <117685.rc602642570@nixpkgs.nixlore.dev>
References: <117685@nixpkgs.nixlore.dev> <117685.rc602642570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117685#discussion_r602697093
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/arpack/default.nix b/pkgs/development/libraries/science/math/arpack/default.nix
> @@ -24,8 +34,7 @@ stdenv.mkDerivation rec {
>  
>    cmakeFlags = [
>      "-DBUILD_SHARED_LIBS=ON"
> -    "-DINTERFACE64=${lib.optionalString blas.isILP64 "1"}"
> -  ];
> +  ] ++ lib.optional blas.isILP64 "-DINTERFACE64=1";

Speaking of which, I'd like:

```
    "-DINTERFACE64=${if blas.isIL64 then 1 else 0}"
```
