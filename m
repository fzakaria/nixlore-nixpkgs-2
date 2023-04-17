From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plausible: add package option
Date: Mon, 17 Apr 2023 19:00:25 +0000
Message-ID: <226689.rc1169162906@nixpkgs.nixlore.dev>
In-Reply-To: <226689.patch.efde50d9f567@nixpkgs.nixlore.dev>
References: <226689@nixpkgs.nixlore.dev> <226689.patch.efde50d9f567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226689#discussion_r1169162906
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/plausible.nix b/nixos/modules/services/web-apps/plausible.nix
> @@ -9,6 +9,15 @@ in {
> [...]
> +    package = mkOption {
> +      default = pkgs.plausible;
> +      type = types.package;
> +      example = literalExpression "pkgs.plausible";
> +      description = lib.mdDoc ''
> +        Plausible package to use.
> +      '';
> +    };

```suggestion
    package = mkPackageOptionMD pkgs "plausible" { };
```
