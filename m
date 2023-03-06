From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/gitea: add nginx configuration
Date: Mon, 06 Mar 2023 18:17:52 +0000
Message-ID: <218020.rc1126847650@nixpkgs.nixlore.dev>
In-Reply-To: <218020.rc1125767465@nixpkgs.nixlore.dev>
References: <218020@nixpkgs.nixlore.dev> <218020.rc1125767465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218020#discussion_r1126847650
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -454,6 +471,41 @@ in
> [...]
>  
> +    services.nginx = lib.mkIf cfg.configureNginx {
> +      enable = true;
> +      virtualHosts."${cfg.domain}" = {
> +        root = "/var/empty";
> +
> +        locations."/" = {
> +          proxyPass = (if cfg.enableUnixSocket then "http://unix:/run/gitea/gitea.sock" else "http://127.0.0.1:${toString(cfg.httpPort)}");

> enableUnixSocket should be the default

If set `services.gitea.enableUnixSocket = true` to default, then gitea won't work without nginx.
