From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/gitea: add nginx configuration
Date: Mon, 20 Mar 2023 08:46:41 +0000
Message-ID: <218020.rc1141788386@nixpkgs.nixlore.dev>
In-Reply-To: <218020.rc1131774269@nixpkgs.nixlore.dev>
References: <218020@nixpkgs.nixlore.dev> <218020.rc1131774269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218020#discussion_r1141788386
X-GitHub-Login: Izorkin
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

By default, the `root` parameter points to the directory `/nix/store/...-nginx-1.22.1/html/`. Or can leave an empty directory.
