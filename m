From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] `types.path`: Do not allow lists of strings
Date: Sat, 31 Dec 2022 00:20:51 +0000
Message-ID: <208168.rc1059554428@nixpkgs.nixlore.dev>
In-Reply-To: <208168.patch.d103811173b7@nixpkgs.nixlore.dev>
References: <208168@nixpkgs.nixlore.dev> <208168.patch.d103811173b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208168#discussion_r1059554428
X-GitHub-Login: ncfavier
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

```suggestion
     String-like values can be used without explicit conversion in most places
     that expect a string.
```

Importantly, in interpolations.

I've actually had in my TODO list for a while to add a `types.stringLike` meant to replace the `either str path` (or, worse, `either str package`) idiom e.g. in [`system.build.installBootLoader`](https://github.com/NixOS/nixpkgs/blob/83d75023879180ffe21169216ad86573a153a303/nixos/modules/system/activation/top-level.nix#L188), [`console.font`](https://github.com/NixOS/nixpkgs/blob/83d75023879180ffe21169216ad86573a153a303/nixos/modules/config/console.nix#L48), etc. Essentially options whose type is "anything Nix accepts in an interpolation".
