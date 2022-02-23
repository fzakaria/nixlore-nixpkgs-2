From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make `lib` more unified and overridable
Date: Wed, 23 Feb 2022 13:14:59 +0000
Message-ID: <157056.rc812878479@nixpkgs.nixlore.dev>
In-Reply-To: <157056.patch.546ae92ea379@nixpkgs.nixlore.dev>
References: <157056@nixpkgs.nixlore.dev> <157056.patch.546ae92ea379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157056#discussion_r812878479
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -112,6 +112,26 @@ in
> [...]
> +      '';
> +      example = literalExpression ''
> +        lib.extend (final: prev: {
> +          # Make lib.foo available in package expressions
> +          foo = "bar";
> +        })
> +      '';
> +      type = types.lazyAttrsOf types.unspecified;

Prohibit merging, as regular attrs merging doesn't compose with overlay style merging.

```suggestion
      type = types.unique
        { message = "`lib` is not suitable for plain attrset merging, as it does not interact well with the `extend` function. Any fixes to `lib` should be applied by invoking `extend` on some original `lib` value."; }
        (types.lazyAttrsOf types.raw);
```
