From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/gitea: add nginx configuration
Date: Sat, 11 Mar 2023 19:44:43 +0000
Message-ID: <218020.rc1133138975@nixpkgs.nixlore.dev>
In-Reply-To: <218020.rc1131774269@nixpkgs.nixlore.dev>
References: <218020@nixpkgs.nixlore.dev> <218020.rc1131774269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218020#discussion_r1133138975
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -454,6 +471,38 @@ in
>        ];
>      };
>  
> +    services.nginx = lib.mkIf cfg.configureNginx {
> +      enable = true;
> +      virtualHosts."${cfg.domain}" = {
> +        root = "/var/empty";

Why is this needed anyways? We either define an `alias` in the relevant locations and everything else will go into `location / {}` anyways and will subsequently proxied to gitea.
