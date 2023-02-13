From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpcd: add IPv6rs option
Date: Mon, 13 Feb 2023 02:27:42 +0000
Message-ID: <215493.rc1103939812@nixpkgs.nixlore.dev>
In-Reply-To: <215493.patch.3ab26f9f0021@nixpkgs.nixlore.dev>
References: <215493@nixpkgs.nixlore.dev> <215493.patch.3ab26f9f0021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215493#discussion_r1103939812
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
> @@ -81,9 +81,12 @@ let
>          noipv6
>        ''}
>  
> -      ${cfg.extraConfig}
> +      ${optionalString (config.networking.enableIPv6 && cfg.IPv6rs == null && staticIPv6Addresses != [ ]) noIPv6rs}
> +      ${optionalString (config.networking.enableIPv6 && cfg.IPv6rs == false) ''

```suggestion
      ${optionalString (config.networking.enableIPv6 && !cfg.IPv6rs) ''
```
