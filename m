From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update mongodb to 4.4/5.0
Date: Fri, 19 Nov 2021 12:20:29 +0000
Message-ID: <137939.rc753146532@nixpkgs.nixlore.dev>
In-Reply-To: <137939.r811142696@nixpkgs.nixlore.dev>
References: <137939@nixpkgs.nixlore.dev> <137939.r811142696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137939#discussion_r753146532
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -1,10 +1,18 @@
> [...]
> +, libiconv
>  , boost-build
>  , fetchpatch
>  , which
> -, toolset ? /**/ if stdenv.cc.isClang  then "clang"
> -            else if stdenv.cc.isGNU    then "gcc"
> -            else null
> +, toolset ? /**/ if stdenv.cc.isClang then "clang"

```suggestion
, toolset ? if stdenv.cc.isClang then "clang"
```
If this is being formatted that comment no longer servers a purpose.
