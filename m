From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/gitea: add nginx configuration
Date: Thu, 26 Jun 2025 16:34:00 +0000
Message-ID: <218020.rc2169460026@nixpkgs.nixlore.dev>
In-Reply-To: <218020.rc2169362929@nixpkgs.nixlore.dev>
References: <218020@nixpkgs.nixlore.dev> <218020.rc2169362929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218020#discussion_r2169460026
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -444,6 +472,13 @@ in
>          COOKIE_NAME = lib.mkDefault "session";
>        };
>  
> +      picture = mkIf cfg.configureNginx {
> +        AVATAR_STORAGE_TYPE = lib.mkDefault "local";
> +        AVATAR_UPLOAD_PATH = lib.mkDefault "avatars";
> +        REPOSITORY_AVATAR_STORAGE_TYPE = lib.mkDefault "local";
> +        REPOSITORY_AVATAR_UPLOAD_PATH = lib.mkDefault "repo-avatars";

If I'm not mistaken, this worked for me using s3 storage minio. In addition, these parameters can be reassigned for use with minio. These parameters will not lead to any conflict.
