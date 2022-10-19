From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/peertube: add nginx configuration
Date: Wed, 19 Oct 2022 21:42:15 +0000
Message-ID: <191061.rc999959544@nixpkgs.nixlore.dev>
In-Reply-To: <191061.patch.abdcfec3a0eb@nixpkgs.nixlore.dev>
References: <191061@nixpkgs.nixlore.dev> <191061.patch.abdcfec3a0eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191061#discussion_r999959544
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
> @@ -441,6 +452,293 @@ in {
> [...]
> +              add_header Content-Type                   'text/plain charset=UTF-8';
> +              add_header Content-Length                 0;
> +              return                                    204;
> +            }
> +            if ($request_method = 'GET') {
> +              add_header Access-Control-Allow-Origin    '*';
> +              add_header Access-Control-Allow-Methods   'GET, OPTIONS';
> +              add_header Access-Control-Allow-Headers   'Range,DNT,X-CustomHeader,Keep-Alive,User-Agent,X-Requested-With,If-Modified-Since,Cache-Control,Content-Type';

Can we put the CORS into a common variable to not repeat them that often?
