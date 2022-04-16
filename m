From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radarr: allow overriding package in module
Date: Sat, 16 Apr 2022 23:01:17 +0000
Message-ID: <168141.rc851679836@nixpkgs.nixlore.dev>
In-Reply-To: <168141.patch.0c0be749646c@nixpkgs.nixlore.dev>
References: <168141@nixpkgs.nixlore.dev> <168141.patch.0c0be749646c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168141#discussion_r851679836
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/radarr.nix b/nixos/modules/services/misc/radarr.nix
> @@ -11,6 +11,15 @@ in
> [...]
>        enable = mkEnableOption "Radarr";
>  
> +      package = mkOption {
> +        description = "Radarr package to use";
> +        default = pkgs.radarr;
> +        defaultText = literalExpression ''
> +          pkgs.radarr
> +        '';

```suggestion
        example = literalExpression "pkgs.radarr";
```
