From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc11: Update back to 11.3 on Darwin
Date: Wed, 26 Oct 2022 03:25:48 +0000
Message-ID: <196565.rc1005176006@nixpkgs.nixlore.dev>
In-Reply-To: <196565.rc1005157460@nixpkgs.nixlore.dev>
References: <196565@nixpkgs.nixlore.dev> <196565.rc1005157460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196565#discussion_r1005176006
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/11/default.nix b/pkgs/development/compilers/gcc/11/default.nix
> @@ -70,10 +64,13 @@ let majorVersion = "11";
> [...]
> -      ++ optional (stdenv.isDarwin && stdenv.isAarch64) (fetchpatch {
> -        url = "https://github.com/fxcoudert/gcc/compare/releases/gcc-11.2.0...gcc-11.2.0-arm-20211201.diff";
> -        sha256 = "sha256-z62s/cXuH9Kgq/oD/OiiZ8LWnX1xl1D43sONnwaEW1w=";
> -      })
> +      ++ optionals stdenv.isDarwin [
> +        (fetchpatch {
> +          # Corresponds to https://github.com/iains/gcc-11-branch/releases/tag/gcc-11.3-darwin-r2
> +          url = "https://github.com/Homebrew/formula-patches/raw/8184603db1db7da12d0fbfa47e1329ba0e21558e/gcc/gcc-11.3.0-arm.diff";

It's from the Homebrew maintainer's [commit message](https://github.com/Homebrew/formula-patches/commit/07e71538ad8adbf6cf570ebcd03851eda02cf10a). Since [our gcc12](https://github.com/NixOS/nixpkgs/pull/189754) uses Homebrew's prepared patch I thought it's simpler to go with theirs as well.
