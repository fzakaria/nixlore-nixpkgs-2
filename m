From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/gitea: add nginx configuration
Date: Thu, 26 Jun 2025 15:41:57 +0000
Message-ID: <218020.rc2169369068@nixpkgs.nixlore.dev>
In-Reply-To: <218020.patch.f39ed76034fc@nixpkgs.nixlore.dev>
References: <218020@nixpkgs.nixlore.dev> <218020.patch.f39ed76034fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218020#discussion_r2169369068
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -331,8 +338,8 @@ in
>  
>                STATIC_ROOT_PATH = mkOption {
>                  type = types.either types.str types.path;
> -                default = cfg.package.data;
> -                defaultText = literalExpression "config.${opt.package}.data";
> +                default = if cfg.configureNginx then "${pkgs.compressDrvWeb cfg.package.data {}}" else "${cfg.package.data}";
> +                defaultText = literalExpression ''if cfg.configureNginx then ''${pkgs.compressDrvWeb cfg.package.data {}} else config.${opt.package}.data'';

```suggestion
                defaultText = literalExpression ''if config.services.gitea.configureNginx then ''${pkgs.compressDrvWeb config.services.gitea.package.data {}} else config.services.gitea.package.data'';
```
