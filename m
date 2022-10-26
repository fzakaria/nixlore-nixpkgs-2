From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc11: Update back to 11.3 on Darwin
Date: Wed, 26 Oct 2022 04:15:23 +0000
Message-ID: <196565.rc1005202290@nixpkgs.nixlore.dev>
In-Reply-To: <196565.rc1005157460@nixpkgs.nixlore.dev>
References: <196565@nixpkgs.nixlore.dev> <196565.rc1005157460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196565#discussion_r1005202290
X-GitHub-Login: bobrik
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

My point is that there are implicit steps that you need to take to get the latest URL.

You link to https://github.com/iains/gcc-11-branch tag page. There is no connection to homebrew URL from there. How will the next person know where to get the patch?

GCC 12 used to point to fxcoudert's repo diff too, until it was changed in 74b420b612c, 657075f9fa599, and 816cb20bd3. I don't think it was the right decision. Homebrew isn't the source of these patches and it doesn't add anything on top, so you might as well use iains's repos where it's obvious how to get the diff from just looking at the URL. You also get the exact tag right in the URL, whereas for homebrew you need extra steps to learn it.
