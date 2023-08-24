From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pretalx: init at 2.3.2
Date: Thu, 24 Aug 2023 12:10:58 +0000
Message-ID: <231684.rc1304229616@nixpkgs.nixlore.dev>
In-Reply-To: <231684.rc1198960903@nixpkgs.nixlore.dev>
References: <231684@nixpkgs.nixlore.dev> <231684.rc1198960903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231684#discussion_r1304229616
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pretalx.nix b/nixos/modules/services/web-apps/pretalx.nix
> @@ -0,0 +1,406 @@
> [...]
> +
> +  format = pkgs.formats.ini {};
> +
> +  extras = cfg.package.optional-dependencies.redis
> +    ++ lib.optionals (cfg.settings.database.backend == "mysql") cfg.package.optional-dependencies.mysql
> +    ++ lib.optionals (cfg.settings.database.backend == "postgresql") cfg.package.optional-dependencies.postgres;
> +
> +  PYTHONPATH = "${cfg.package.PYTHONPATH}:${cfg.package.python.pkgs.makePythonPath extras}";

Would this be enough for you @adisbladis https://github.com/NixOS/nixpkgs/commit/e9ada499eba5706a8ad2320cb1ed1dcd5350a613 ?
