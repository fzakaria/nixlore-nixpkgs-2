From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] `types.path`: Do not allow lists of strings
Date: Sat, 31 Dec 2022 00:40:45 +0000
Message-ID: <208168.rc1059557096@nixpkgs.nixlore.dev>
In-Reply-To: <208168.rc1059554428@nixpkgs.nixlore.dev>
References: <208168@nixpkgs.nixlore.dev> <208168.rc1059554428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208168#discussion_r1059557096
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -798,10 +799,31 @@ rec {
> [...]
> +    elem (typeOf x) [ "null" "int" "float" "bool" ] ||
> +    (isList x && lib.all isConvertibleWithToString x);
> +
> +  /* Check whether a value can be coerced to a string.
> +     The value must be a string, path, or attribute set.
> +
> +     StringLike values can be used without explicit conversion in most functions
> +     that expect a string.

Applied.



> [`console.font`](https://github.com/NixOS/nixpkgs/blob/83d75023879180ffe21169216ad86573a153a303/nixos/modules/config/console.nix#L48),

I think the current type for this one is actually nice, because the two types have quite different interpretations. It adds a bit of meaning compared to `stringLike`, even if that would be sufficient.
