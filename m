From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/doc: render option values using `lib.generators.toPretty`
Date: Sun, 06 Nov 2022 16:57:01 +0000
Message-ID: <199363.rc1014861982@nixpkgs.nixlore.dev>
In-Reply-To: <199363.rc1014653485@nixpkgs.nixlore.dev>
References: <199363@nixpkgs.nixlore.dev> <199363.rc1014653485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199363#discussion_r1014861982
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
> @@ -51,7 +51,11 @@ let
> [...]
>              if isAttrs value then
>                scrubDerivations wholeName value
> -              // (optionalAttrs (isDerivation value) { outPath = "\${${wholeName}}"; })
> +              // optionalAttrs (isDerivation value) {
> +                outPath = "\${${wholeName}}";
> +                drvPath = wholeName;
> +                __pretty = _: wholeName; val = null;
> +              }

> The `"\${${wholeName}}"` hack currently makes this render "nicely" but this is arguably a bug with `toPretty`:

I agree that this is a bug, but is it a reason to drop easy `pkgs.foo` interpolation from the docs?

It could be made to work well by
 - fixing the escaping first
 - making the escaping customizable (function passed to `toPretty`)
 - pass a custom escaping function, which at the end replaces a special syntax like `$$${{{` to `${` so that antiquotations are representable without stealing too much from the normal string literals.
 - make `pkgs.foo.outPath = "\$\$\${{{pkgs.foo}"`
 - toPretty will print the right expression
