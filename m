From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: clear clients Connection headers
Date: Sat, 29 Oct 2022 14:31:36 +0000
Message-ID: <196154.rc1008709667@nixpkgs.nixlore.dev>
In-Reply-To: <196154.rc997269224@nixpkgs.nixlore.dev>
References: <196154@nixpkgs.nixlore.dev> <196154.rc997269224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196154#discussion_r1008709667
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -164,8 +164,9 @@ let
>          proxy_send_timeout      ${cfg.proxyTimeout};
>          proxy_read_timeout      ${cfg.proxyTimeout};
>          proxy_http_version      1.1;
> -        include ${recommendedProxyConfig};
> -      ''}
> +        # don't let clients close the keep-alive connection to upstream
> +        proxy_set_header        "Connection" "";

Thanks for the link. I now understand why this change is recommended. But it changes the existing behaviour of nginx, you should spend an entry in the release notes.
