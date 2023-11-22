From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/gitea: add nginx configuration
Date: Wed, 22 Nov 2023 05:09:22 +0000
Message-ID: <218020.rc1401511416@nixpkgs.nixlore.dev>
In-Reply-To: <218020.rc1401308719@nixpkgs.nixlore.dev>
References: <218020@nixpkgs.nixlore.dev> <218020.rc1401308719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218020#discussion_r1401511416
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -421,15 +436,27 @@ in
> [...]
>          COOKIE_NAME = lib.mkDefault "session";
>        };
>  
> +      picture = mkIf cfg.configureNginx {
> +        AVATAR_STORAGE_TYPE = lib.mkDefault "local";
> +        AVATAR_UPLOAD_PATH = lib.mkDefault "data/avatars";
> +        REPOSITORY_AVATAR_STORAGE_TYPE = lib.mkDefault "local";
> +        REPOSITORY_AVATAR_UPLOAD_PATH = lib.mkDefault "data/repo-avatars";

Thanks, fixed!
