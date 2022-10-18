From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: clear clients Connection headers
Date: Tue, 18 Oct 2022 21:41:53 +0000
Message-ID: <196154.rc998737567@nixpkgs.nixlore.dev>
In-Reply-To: <196154.rc996321753@nixpkgs.nixlore.dev>
References: <196154@nixpkgs.nixlore.dev> <196154.rc996321753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196154#discussion_r998737567
X-GitHub-Login: SuperSandro2000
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

My nginx config is almost 1700 lines long and when researching things this was a constant annoyance because I often would need to open that file to know which options where already set in it. If we would be using include more often for eg vhosts than this would be normal but right now it is rarely used eg mime types, fastcgi params and uwsgi params use it. But for proxy settings half of the settings are in vhosts and the other half in this file which is not optimal.
