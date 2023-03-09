From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/gitea: add nginx configuration
Date: Thu, 09 Mar 2023 23:56:59 +0000
Message-ID: <218020.rc1131773915@nixpkgs.nixlore.dev>
In-Reply-To: <218020.patch.f39ed76034fc@nixpkgs.nixlore.dev>
References: <218020@nixpkgs.nixlore.dev> <218020.patch.f39ed76034fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218020#discussion_r1131773915
X-GitHub-Login: emilylange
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

This could also be dropped if we just reverse proxy everything to gitea instead of serving specific parts directly from disk.
