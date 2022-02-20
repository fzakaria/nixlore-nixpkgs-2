From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: use LoadCredential to read secrets
Date: Sun, 20 Feb 2022 16:16:55 +0000
Message-ID: <152141.rc810649348@nixpkgs.nixlore.dev>
In-Reply-To: <152141.patch.0caa7e37a002@nixpkgs.nixlore.dev>
References: <152141@nixpkgs.nixlore.dev> <152141.patch.0caa7e37a002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152141#discussion_r810649348
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -779,6 +774,11 @@ in {
>            '';
>            serviceConfig.Type = "oneshot";
>            serviceConfig.User = "nextcloud";
> +          serviceConfig.LoadCredential = lib.flatten [
> +            "adminpass:${cfg.config.adminpassFile}"
> +            (lib.optional (cfg.config.dbpassFile != null) "dbpass:${cfg.config.dbpassFile}")
> +            (lib.optional (cfg.config.objectstore.s3.enable) "s3:${cfg.config.objectstore.s3.secretFile}")
> +          ];

Rather than duplicating the value of `LoadCredential` for several services, how about declaring it once at the top?

Also, how about

``` nix
[ "adminpass:${cfg.config.adminpassFile}" ]
++ lib.optional (cfg.config.dbpassFile != null) "dbpass:${cfg.config.dbpassFile}"
```
