From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/gitea: add nginx configuration
Date: Sat, 11 Mar 2023 22:14:26 +0000
Message-ID: <218020.rc1133154254@nixpkgs.nixlore.dev>
In-Reply-To: <218020.rc1131773887@nixpkgs.nixlore.dev>
References: <218020@nixpkgs.nixlore.dev> <218020.rc1131773887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218020#discussion_r1133154254
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -454,6 +471,38 @@ in
> [...]
> +          extraConfig = ''
> +            default_type "image";
> +          '' + nginxCommonHeaders;
> +        };
> +
> +        locations."^~ ${cfg.settings.server.STATIC_URL_PREFIX}/assets/" = {
> +          alias = "${cfg.package.data}/public/";
> +          tryFiles = "$uri =404";

`/avatars/` (and `/repo-avatars/`, for that matter) isn't static, though.
It dynamically resizes the image based on the `?size` uri parameter.

And can be overwritten via `picture.AVATAR_UPLOAD_PATH` (`picture.REPOSITORY_AVATAR_UPLOAD_PATH`), which would break `"${cfg.stateDir}/data/avatars/"`.

Furthermore, those could be stored remotely using an entirely different storage driver using `AVATAR_STORAGE_TYPE` (`REPOSITORY_AVATAR_STORAGE_TYPE`).

I stand by what I said and do not understand why this nixos/gitea module needs to be made more complex than it needs to be.
