From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: add WORK_PATH to config, fix 1.20
Date: Sun, 09 Jul 2023 16:51:43 +0000
Message-ID: <241497.rc1257512481@nixpkgs.nixlore.dev>
In-Reply-To: <241497.rc1252939233@nixpkgs.nixlore.dev>
References: <241497@nixpkgs.nixlore.dev> <241497.rc1252939233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241497#discussion_r1257512481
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

I don't really know what's going on either. If there is no `WORK_PATH` in `app.ini`, it will try to add it (possibly from that env var you're mentioning). That will fail when app.ini is read-only.

Maybe that could be considered a bug upstream, but I wanted to leave this here, so that we already know when doing the update.
