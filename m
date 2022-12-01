From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: clear clients Connection headers
Date: Thu, 01 Dec 2022 14:02:41 +0000
Message-ID: <196154.rc1037145808@nixpkgs.nixlore.dev>
In-Reply-To: <196154.rc996321753@nixpkgs.nixlore.dev>
References: <196154@nixpkgs.nixlore.dev> <196154.rc996321753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196154#discussion_r1037145808
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -56,7 +56,7 @@ let
>      REDIRECT_STATUS   = "200";
>    };
>  
> -  recommendedProxyConfig = pkgs.writeText "nginx-recommended-proxy-headers.conf" ''
> +  recommendedProxyConfig = ''

I don't necessarily agree this warrants the removal of that option, my NGINX config is also very long, but it feels okay to me to know those are in a file.
My proposal is to keep the current behavior in this PR so we can merge it and you can open a PR to discuss removing this file?
