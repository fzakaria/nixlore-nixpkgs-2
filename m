From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: change `acmeCA` default to `null`, omit empty `bind` directive
Date: Thu, 16 Mar 2023 13:12:42 +0000
Message-ID: <219791.rc1138639829@nixpkgs.nixlore.dev>
In-Reply-To: <219791.rc1136770656@nixpkgs.nixlore.dev>
References: <219791@nixpkgs.nixlore.dev> <219791.rc1136770656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219791#discussion_r1138639829
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -245,15 +245,22 @@ in
>      };
>  
>      acmeCA = mkOption {
> -      default = "https://acme-v02.api.letsencrypt.org/directory";
> +      default = null;
>        example = "https://acme-staging-v02.api.letsencrypt.org/directory";

I'm guessing maybe the testing/staging endpoint for zerossl but IDK if that actually exists

https://caddyserver.com/docs/caddyfile/options#acme-ca

> It is strongly recommended to set this to Let's Encrypt's [staging endpoint](https://letsencrypt.org/docs/staging-environment/) for testing or development. Default: ZeroSSL and Let's Encrypt's production endpoints.
