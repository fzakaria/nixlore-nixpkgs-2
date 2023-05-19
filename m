From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pretalx: init at 2.3.2
Date: Fri, 19 May 2023 13:29:47 +0000
Message-ID: <231684.rc1198960903@nixpkgs.nixlore.dev>
In-Reply-To: <231684.patch.eebf10f83d2c@nixpkgs.nixlore.dev>
References: <231684@nixpkgs.nixlore.dev> <231684.patch.eebf10f83d2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231684#discussion_r1198960903
X-GitHub-Login: adisbladis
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

Could you construct an env using `withPackages` instead? I don't know if it's a problem in this particular instance, but we don't want spawned child processes to inherit `PYTHONPATH`.
