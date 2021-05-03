From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] formats.ini: Introduce `listToValue` argument
Date: Mon, 03 May 2021 19:38:27 +0000
Message-ID: <121613.rc625319801@nixpkgs.nixlore.dev>
In-Reply-To: <121613.patch.b1c0af02e3e8@nixpkgs.nixlore.dev>
References: <121613@nixpkgs.nixlore.dev> <121613.patch.b1c0af02e3e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121613#discussion_r625319801
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -70,16 +70,23 @@ rec {
> [...]
> -    generate = name: value: pkgs.writeText name (lib.generators.toINI args value);
> +    generate = name: value:
> +      let
> +        transformedValue =
> +          if listsAsDuplicateKeys || listToValue == null then value
> +          else lib.mapAttrs (section: lib.mapAttrs (key: val:
> +            if lib.isList val then listToValue val else val
> +          )) value;

```suggestion
          if listToValue != null then
            lib.mapAttrs (section: lib.mapAttrs (key: val:
              if lib.isList val then listToValue val else val
            )) value
          else
            value;
```
