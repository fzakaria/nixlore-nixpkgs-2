From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/gitea: add nginx configuration
Date: Thu, 26 Jun 2025 15:40:36 +0000
Message-ID: <218020.rc2169366394@nixpkgs.nixlore.dev>
In-Reply-To: <218020.patch.f39ed76034fc@nixpkgs.nixlore.dev>
References: <218020@nixpkgs.nixlore.dev> <218020.patch.f39ed76034fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218020#discussion_r2169366394
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -444,6 +472,13 @@ in
> [...]
>        };
>  
> +      picture = mkIf cfg.configureNginx {
> +        AVATAR_STORAGE_TYPE = lib.mkDefault "local";
> +        AVATAR_UPLOAD_PATH = lib.mkDefault "avatars";
> +        REPOSITORY_AVATAR_STORAGE_TYPE = lib.mkDefault "local";
> +        REPOSITORY_AVATAR_UPLOAD_PATH = lib.mkDefault "repo-avatars";
> +      };

```suggestion
      };

      storage.STORAGE_TYPE = lib.mkDefault "storage";
```
