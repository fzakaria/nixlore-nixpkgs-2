From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/gitea: add nginx configuration
Date: Thu, 16 Nov 2023 13:55:05 +0000
Message-ID: <218020.rc1395731753@nixpkgs.nixlore.dev>
In-Reply-To: <218020.rc1395634433@nixpkgs.nixlore.dev>
References: <218020@nixpkgs.nixlore.dev> <218020.rc1395634433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218020#discussion_r1395731753
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -478,6 +505,47 @@ in
> [...]
>  
> +    services.nginx = lib.mkIf cfg.configureNginx {
> +      enable = true;
> +      virtualHosts."${cfg.settings.server.DOMAIN}" = {
> +        root = "/var/empty";
> +
> +        locations."/" = {
> +          proxyPass = if (cfg.settings.server.PROTOCOL == "http+unix") then "http://unix:${cfg.settings.server.HTTP_ADDR}" else "http://127.0.0.1:${toString cfg.httpPort}";

Replaced to use nginx upstreams option.
