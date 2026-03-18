From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add support for RFC108 imperative containers
Date: Wed, 18 Mar 2026 06:41:44 +0000
Message-ID: <216025.rc2951267755@nixpkgs.nixlore.dev>
In-Reply-To: <216025@nixpkgs.nixlore.dev>
References: <216025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216025#discussion_r2951267755
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/resolvconf.nix b/nixos/modules/config/resolvconf.nix
> @@ -69,8 +69,8 @@ in
>  
>        enable = lib.mkOption {
>          type = lib.types.bool;
> -        default = !(config.environment.etc ? "resolv.conf");
> -        defaultText = lib.literalExpression ''!(config.environment.etc ? "resolv.conf")'';
> +        default = !config.services.resolved.enable;

I would do this from the resolved module and simply set `default = true` here. Since resolved is optional and off by default, it should be that module responsibility to disable resolvconf and avoid conflicts.
