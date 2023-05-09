From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: default createLocally to false
Date: Tue, 09 May 2023 20:14:08 +0000
Message-ID: <230888.rc1189088589@nixpkgs.nixlore.dev>
In-Reply-To: <230888.rc1189017297@nixpkgs.nixlore.dev>
References: <230888@nixpkgs.nixlore.dev> <230888.rc1189017297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230888#discussion_r1189088589
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -741,9 +741,8 @@ in {
>      { assertions = [
>        { assertion = cfg.database.createLocally -> cfg.config.dbpassFile == null;
>          message = ''
> -          Using `services.nextcloud.database.createLocally` (that now defaults
> -          to true) with database password authentication is no longer
> -          supported.
> +          Using `services.nextcloud.database.createLocally` with database
> +          password authentication is no longer supported.

Actually, this is covered by the paragraph right below:
```
          If you want this module to manage your nextcloud database for you,
          unset `services.nextcloud.config.dbpassFile` and
          `services.nextcloud.config.dbhost` to use socket authentication
          instead of password.
``` 

 Should I duplicate that info anyway?
