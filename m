From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/gitea: add nginx configuration
Date: Sun, 19 Mar 2023 21:34:42 +0000
Message-ID: <218020.rc1141475025@nixpkgs.nixlore.dev>
In-Reply-To: <218020.rc1131773915@nixpkgs.nixlore.dev>
References: <218020@nixpkgs.nixlore.dev> <218020.rc1131773915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218020#discussion_r1141475025
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -617,7 +666,9 @@ in
>        };
>      };
>  
> -    users.groups.gitea = {};
> +    users.groups.gitea = {
> +      members = lib.optional cfg.configureNginx config.services.nginx.user;
> +    };

If we are using unix sockets then I think we need this.
