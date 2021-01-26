From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grocy: add new option to configure http security headers
Date: Tue, 26 Jan 2021 17:41:26 +0000
Message-ID: <110860.rc564704277@nixpkgs.nixlore.dev>
In-Reply-To: <110860.patch.c84a3081f905@nixpkgs.nixlore.dev>
References: <110860@nixpkgs.nixlore.dev> <110860.patch.c84a3081f905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110860#discussion_r564704277
X-GitHub-Login: Ma27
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

This is not a good idea: as soon as one adds one other header, the other ones will be removed by default.
