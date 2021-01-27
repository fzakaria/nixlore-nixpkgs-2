From: "Jakobu5" <Jakobu5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grocy: add new option to configure http security headers
Date: Wed, 27 Jan 2021 09:37:48 +0000
Message-ID: <110860.rc565159508@nixpkgs.nixlore.dev>
In-Reply-To: <110860.rc564704277@nixpkgs.nixlore.dev>
References: <110860@nixpkgs.nixlore.dev> <110860.rc564704277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110860#discussion_r565159508
X-GitHub-Login: Jakobu5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/grocy.nix b/nixos/modules/services/web-apps/grocy.nix
> @@ -24,6 +24,19 @@ in {
>        '';
>      };
>  
> +    nginx.securityHeaders = mkOption {
> +      type = types.str;
> +      default = ''

Maybe the option should be `types.bool`. If `false` no headers will be included into the configuration. If `true` a set of security headers will be included into the configuration.
