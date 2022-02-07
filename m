From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Mon, 07 Feb 2022 20:35:47 +0000
Message-ID: <119942.rc801036608@nixpkgs.nixlore.dev>
In-Reply-To: <119942.patch.0e00acafe9dc@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev> <119942.patch.0e00acafe9dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#discussion_r801036608
X-GitHub-Login: lilyball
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

Encouraging the use of the name `finalAttrs:` feels a bit unwieldy. The manual should document the usage we actually want people to write. I would suggest going either with `final` or with `self` (leaning towards `final` as this is just the arguments, not the derivation).
