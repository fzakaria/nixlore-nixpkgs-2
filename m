From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: sync nginx configuration with upstream's recommendation
Date: Thu, 23 Mar 2023 13:42:06 +0000
Message-ID: <198130.rc1146218569@nixpkgs.nixlore.dev>
In-Reply-To: <198130.rc1144063018@nixpkgs.nixlore.dev>
References: <198130@nixpkgs.nixlore.dev> <198130.rc1144063018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198130#discussion_r1146218569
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

Upstream does not support configuration for the HTTP3 protocol. This requires nginx to be installed with support for this protocol.
