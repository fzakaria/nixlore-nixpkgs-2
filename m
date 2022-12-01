From: "kradalby" <kradalby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headscale: make module conform with rfc42 and upstream (0.17.1) config.
Date: Thu, 01 Dec 2022 16:37:15 +0000
Message-ID: <203938.rc1037336169@nixpkgs.nixlore.dev>
In-Reply-To: <203938.rc1037320021@nixpkgs.nixlore.dev>
References: <203938@nixpkgs.nixlore.dev> <203938.rc1037320021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203938#discussion_r1037336169
X-GitHub-Login: kradalby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -434,12 +419,12 @@ in
>        environment.GIN_MODE = "release";
>  
>        script = ''
> -        ${optionalString (cfg.database.passwordFile != null) ''
> -          export HEADSCALE_DB_PASS="$(head -n1 ${escapeShellArg cfg.database.passwordFile})"
> +        ${optionalString (cfg.setting.db_password_file != null) ''
> +          export HEADSCALE_DB_PASS="$(head -n1 ${escapeShellArg cfg.setting.db_password_file})"

fixed
