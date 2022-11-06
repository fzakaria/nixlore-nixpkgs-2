From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/doc: render option values using `lib.generators.toPretty`
Date: Sun, 06 Nov 2022 16:15:26 +0000
Message-ID: <199363.rc1014856413@nixpkgs.nixlore.dev>
In-Reply-To: <199363.rc1014653485@nixpkgs.nixlore.dev>
References: <199363@nixpkgs.nixlore.dev> <199363.rc1014653485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199363#discussion_r1014856413
X-GitHub-Login: ncfavier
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

I think I agree. My main concern are things like `default = "... ${pkgs.foo} ..."` without a `defaultText`. The `"\${${wholeName}}"` hack currently makes this render "nicely" but this is arguably a bug with `toPretty`: the interpolation should be escaped, so that it doesn't look nice anymore. I think I'd like to do something like

```
// optionalAttrs (isDerivation value) {
  outPath = throw "attempt to use a derivation in options documentation";
  drvPath = # same
}
```

It's a bit annoying that this has to be decided at the level of the evaluation, rather than in the generic `make-options-doc`, so that out-of-tree projects have to make their own decision. But probably fine.
