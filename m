From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: add package-option
Date: Wed, 01 Feb 2023 02:05:10 +0000
Message-ID: <213482.rc1092679288@nixpkgs.nixlore.dev>
In-Reply-To: <213482.patch.528f7bfd5dc7@nixpkgs.nixlore.dev>
References: <213482@nixpkgs.nixlore.dev> <213482.patch.528f7bfd5dc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213482#discussion_r1092679288
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/sway.nix b/nixos/modules/programs/sway.nix
> @@ -42,6 +42,19 @@ in {
>        <https://github.com/swaywm/sway/wiki> and
>        "man 5 sway" for more information'');
> 
> +    package = mkOption {
> +      type = with types; nullOr package;
> +      default = defaultSwayPackage;
> +      defaultText = literalExpression "pkgs.sway";
> +      description = ''

```suggestion
      description = lib.mdDoc ''
```
