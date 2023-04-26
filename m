From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fail2ban: update bantime options
Date: Wed, 26 Apr 2023 20:09:08 +0000
Message-ID: <226693.rc1178345881@nixpkgs.nixlore.dev>
In-Reply-To: <226693.rc1178303193@nixpkgs.nixlore.dev>
References: <226693@nixpkgs.nixlore.dev> <226693.rc1178303193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226693#discussion_r1178345881
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -262,6 +262,14 @@ in
> [...]
> +        assertion = (cfg.bantime-increment.formula == null || cfg.bantime-increment.multipliers == null);
> +        message = ''
> +          Either `bantime-increment.formula` or `bantime-increment.multipliers` must be specified.
> +        '';
> +      }
> +    ];
>  
>      warnings = mkIf (config.networking.firewall.enable == false && config.networking.nftables.enable == false) [

Fixed.
