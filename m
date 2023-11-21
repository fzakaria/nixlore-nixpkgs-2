From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/gitea: add nginx configuration
Date: Tue, 21 Nov 2023 22:54:51 +0000
Message-ID: <218020.rc1401308719@nixpkgs.nixlore.dev>
In-Reply-To: <218020.patch.f39ed76034fc@nixpkgs.nixlore.dev>
References: <218020@nixpkgs.nixlore.dev> <218020.patch.f39ed76034fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218020#discussion_r1401308719
X-GitHub-Login: SuperSandro2000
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

```suggestion
        AVATAR_UPLOAD_PATH = lib.mkDefault "avatars";
        REPOSITORY_AVATAR_STORAGE_TYPE = lib.mkDefault "local";
        REPOSITORY_AVATAR_UPLOAD_PATH = lib.mkDefault "repo-avatars";
```
I am on gitea 1.21 and before I had actually twice data in the final path eg `/var/lib/gitea/data/data/repo-avatars/43`
