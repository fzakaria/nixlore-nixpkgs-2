From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add support for RFC108 imperative containers
Date: Fri, 20 Mar 2026 20:58:20 +0000
Message-ID: <216025.rc2967953275@nixpkgs.nixlore.dev>
In-Reply-To: <216025.rc2951267755@nixpkgs.nixlore.dev>
References: <216025@nixpkgs.nixlore.dev> <216025.rc2951267755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216025#discussion_r2967953275
X-GitHub-Login: m1cr0man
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

Good idea, I'll give that a try now.
