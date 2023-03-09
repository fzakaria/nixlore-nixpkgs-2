From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/gitea: add nginx configuration
Date: Thu, 09 Mar 2023 15:12:27 +0000
Message-ID: <218020.rc1131174292@nixpkgs.nixlore.dev>
In-Reply-To: <218020.rc1125767465@nixpkgs.nixlore.dev>
References: <218020@nixpkgs.nixlore.dev> <218020.rc1125767465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218020#discussion_r1131174292
X-GitHub-Login: SuperSandro2000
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

Can we make it the default when nginx is used? That should work.
