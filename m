From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: add WORK_PATH to config, fix 1.20
Date: Wed, 05 Jul 2023 11:03:37 +0000
Message-ID: <241497.rc1252939233@nixpkgs.nixlore.dev>
In-Reply-To: <241497.patch.5205c73d9311@nixpkgs.nixlore.dev>
References: <241497@nixpkgs.nixlore.dev> <241497.patch.5205c73d9311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241497#discussion_r1252939233
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -15,6 +15,7 @@ let
>      APP_NAME = ${cfg.appName}
>      RUN_USER = ${cfg.user}
>      RUN_MODE = prod
> +    WORK_PATH = ${cfg.stateDir}

I was wondering if it wouldn't be worth pulling up the `extraConfig` line (`${optionalString (cfg.extraConfig != null) cfg.extraConfig}`) to before the main `settings` section.

That way, a non-sectioned setting like `WORK_PATH` could be added via `extraConfig` as well. Right now such a setting would get assigned randomly to whatever the last `settings` section turned out to be, right?

Do you see any trade-offs here, @emilylange?
