From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/options: Add mkPackageOption
Date: Thu, 20 Jan 2022 12:11:18 +0000
Message-ID: <155669.rc788703071@nixpkgs.nixlore.dev>
In-Reply-To: <155669.patch.c008b3d100a7@nixpkgs.nixlore.dev>
References: <155669@nixpkgs.nixlore.dev> <155669.patch.c008b3d100a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155669#discussion_r788703071
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -99,6 +103,33 @@ rec {
> [...]
> +      else
> +        default;
> +    in mkOption {
> +      type = lib.types.package;
> +      description = "The ${name} package to use.";
> +      default = attrByPath default'
> +        (throw "${concatStringsSep "." default'} cannot be found in pkgs") pkgs;
> +      defaultText = literalExpression (concatStringsSep "." default');

```suggestion
      defaultText = literalExpression ("pkgs." + concatStringsSep "." default');
```
