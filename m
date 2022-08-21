From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc12: 12.1.0 -> 12.2.0
Date: Sun, 21 Aug 2022 12:50:57 +0000
Message-ID: <187418.rc950841258@nixpkgs.nixlore.dev>
In-Reply-To: <187418.patch.657075f9fa59@nixpkgs.nixlore.dev>
References: <187418@nixpkgs.nixlore.dev> <187418.patch.657075f9fa59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187418#discussion_r950841258
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/12/default.nix b/pkgs/development/compilers/gcc/12/default.nix
> @@ -66,12 +66,11 @@ let majorVersion = "12";
> [...]
> -        ./PR106102-musl-poison-cpp.patch
> -        ./PR106102-musl-poison-jit.patch
>        ] ++ optional (stdenv.isDarwin && stdenv.isAarch64) (fetchpatch {
> -        url = "https://github.com/Homebrew/formula-patches/raw/76677f2b/gcc/gcc-12.1.0-arm.diff";
> -        sha256 = "sha256-IcCYHSCAElJqTAZELJnRRWo0/SlkgQzSvoMjYr3pgD0=";
> +        # TODO: switch back to Homebrew patches:
> +        #   was "https://github.com/Homebrew/formula-patches/raw/76677f2b/gcc/gcc-12.1.0-arm.diff"
> +        url = "https://github.com/tjni/gcc-12-branch/compare/releases/gcc-12.2...gcc-12-2-darwin.diff";

```suggestion
        name = "gcc-12-darwin-aarch64-support.patch";
        url = "https://github.com/tjni/gcc-12-branch/compare/releases/gcc-12.2...gcc-12-2-darwin.diff";
```

Or some other helpful name you think is better.
