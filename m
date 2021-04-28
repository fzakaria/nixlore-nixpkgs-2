From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: init
Date: Wed, 28 Apr 2021 01:50:34 +0000
Message-ID: <120568.rc621748851@nixpkgs.nixlore.dev>
In-Reply-To: <120568.rc621732149@nixpkgs.nixlore.dev>
References: <120568@nixpkgs.nixlore.dev> <120568.rc621732149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120568#discussion_r621748851
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/adguardhome.nix b/nixos/modules/services/networking/adguardhome.nix
> @@ -0,0 +1,97 @@
> [...]
> +      default = "/etc/AdGuardHome/AdGuardHome.yaml";
> +      type = path;
> +      description = ''
> +        Path to the config file.
> +      '';
> +    };
> +
> +    workDir = mkOption {

This is where AdGuard Home stores filter lists / it's internal database. I was just copying AdGuard Home's terminology for `workDir` (which I saw used in a few other modules). But `stateDir` is more appropriate, I'll change it (in the morning 😴).
