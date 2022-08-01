From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lemmy: improve module and add test
Date: Mon, 01 Aug 2022 22:40:50 +0000
Message-ID: <183613.rc934972050@nixpkgs.nixlore.dev>
In-Reply-To: <183613.patch.a39ae5cfd5dc@nixpkgs.nixlore.dev>
References: <183613@nixpkgs.nixlore.dev> <183613.patch.a39ae5cfd5dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183613#discussion_r934972050
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
> @@ -164,31 +162,28 @@ in
> [...]
> +        after = [ "pict-rs.service" ] ++ lib.optionals cfg.settings.database.createLocally [ "postgresql.service" ];
>  
> -        requires = lib.optionals cfg.settings.database.createLocally [ "lemmy-postgresql.service" ];
> +        requires = lib.optionals cfg.settings.database.createLocally [ "postgresql.service" ];
>  
>          # script is needed here since loadcredential is not accessible on ExecPreStart
>          script = ''
>            ${pkgs.coreutils}/bin/install -m 600 ${settingsFormat.generate "config.hjson" cfg.settings} /run/lemmy/config.hjson

```suggestion
          install -m 600 ${settingsFormat.generate "config.hjson" cfg.settings} /run/lemmy/config.hjson
```
add those to path
