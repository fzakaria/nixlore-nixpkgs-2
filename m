From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Wed, 09 Feb 2022 11:21:09 +0000
Message-ID: <119942.rc802556473@nixpkgs.nixlore.dev>
In-Reply-To: <119942.rc801036608@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev> <119942.rc801036608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#discussion_r802556473
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -317,6 +317,61 @@ The script will be usually run from the root of the Nixpkgs repository but you s
> [...]
>  For information about how to run the updates, execute `nix-shell maintainers/scripts/update.nix`.
>  
> +### Recursive attributes in `mkDerivation`
> +
> +If you pass a function to `mkDerivation`, it will receive as its argument the final arguments, considering use of `overrideAttrs`. For example:
> +
> +```nix
> +mkDerivation (finalAttrs: {

`finalAttrs` is unambiguous, avoiding name shadowing when used in an overlay that uses names conforming to what's expected from flakes - `final` and `prev` are taken.

`self` is from the older overlay naming convention, which is not great but less of an issue for name shadowing reasons. I would like to include `attrs` though, because it conforms with `overrideAttrs`, hinting a tiny bit that it's about the `mkDerivation` arguments, not the result.
