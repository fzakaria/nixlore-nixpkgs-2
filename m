From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Fri, 02 Sep 2022 13:03:10 +0000
Message-ID: <119132.rc961657333@nixpkgs.nixlore.dev>
In-Reply-To: <119132.rc961101454@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.rc961101454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r961657333
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mobilizon.nix b/nixos/modules/services/web-apps/mobilizon.nix
> @@ -0,0 +1,438 @@
> [...]
> +  isLocalPostgres = repoSettings.socket_dir != null;
> +
> +  dbUser = if repoSettings.username != null then repoSettings.username else "mobilizon";
> +
> +  postgresql = config.services.postgresql.package;
> +  postgresqlSocketDir = "/var/run/postgresql";
> +
> +  secretEnvFile = "/var/lib/mobilizon/secret-env.sh";

It only contains secrets that are generated once at runtime. Why would users want to generate the secrets by themselves?
I'd rather see it as state that is generated once and then needs to be backupped, like stuff in the db e.g.
