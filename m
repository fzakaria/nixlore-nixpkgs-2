From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add support for RFC108 imperative containers
Date: Tue, 07 Apr 2026 04:01:50 +0000
Message-ID: <216025.rc3042791159@nixpkgs.nixlore.dev>
In-Reply-To: <216025@nixpkgs.nixlore.dev>
References: <216025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216025#discussion_r3042791159
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/resolvconf.nix b/nixos/modules/config/resolvconf.nix
> @@ -69,8 +69,7 @@ in
>  
>        enable = lib.mkOption {
>          type = lib.types.bool;
> -        default = !(config.environment.etc ? "resolv.conf");
> -        defaultText = lib.literalExpression ''!(config.environment.etc ? "resolv.conf")'';
> +        default = true;

This change seems contentious. What about systemd-resolved, which symlinks /etc/resolv.conf to a file managed by that service?
