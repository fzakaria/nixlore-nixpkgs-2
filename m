From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchpatch: improve error message when sha256 isnt set
Date: Mon, 24 Jan 2022 17:34:43 +0000
Message-ID: <156561.rc790997024@nixpkgs.nixlore.dev>
In-Reply-To: <156561.rc790993787@nixpkgs.nixlore.dev>
References: <156561@nixpkgs.nixlore.dev> <156561.rc790993787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156561#discussion_r790997024
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchpatch/default.nix b/pkgs/build-support/fetchpatch/default.nix
> @@ -13,15 +13,20 @@ in
> [...]
> +  tmpname = lib.replaceStrings [ "+" "/" "=" ] [ "-" "_" "" ] args.sha256 or "";
>  in
>  fetchurl ({
>    postFetch = ''
>      tmpfile="$TMPDIR/${tmpname}"
> +
> +    # Cleanly exit if sha256 isn't correctly set, to display fetchurl's error message.
> +    [[ "$tmpfile" = "$NIX_BUILD_TOP/" ]] && exit 0

> Huh... Isn't it better to do this check as:

It is! Thanks :)

> Also, changing exit 0 to exit 1 to indicate that this is an error.

Doing this causes the entire builder to quit, so `fetchurl`'s error message isn't shown.
