From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: sync nginx configuration with upstream's recommendation
Date: Wed, 22 Mar 2023 07:04:02 +0000
Message-ID: <198130.rc1144314175@nixpkgs.nixlore.dev>
In-Reply-To: <198130.rc1144063018@nixpkgs.nixlore.dev>
References: <198130@nixpkgs.nixlore.dev> <198130.rc1144063018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198130#discussion_r1144314175
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -110,6 +110,20 @@ let
>      $sudo ${cfg.package}/bin/tootctl "$@"
>    '';
>  
> +  nginxCommonHeaders = ''
> +    add_header Strict-Transport-Security 'max-age=63072000; includeSubDomains';
> +  '' + lib.optionalString config.services.nginx.virtualHosts.${cfg.localDomain}.http3 ''
> +    add_header Alt-Svc 'h3=":$server_port"; ma=86400';

From official documentation:
`
There could be several add_header directives. These directives are inherited from the previous configuration level if and only if there are no add_header directives defined on the current level.
`
https://nginx.org/en/docs/http/ngx_http_headers_module.html#add_header
