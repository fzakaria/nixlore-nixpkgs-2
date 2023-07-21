From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgradeFrom` option
Date: Fri, 21 Jul 2023 17:39:49 +0000
Message-ID: <237838.rc1270926712@nixpkgs.nixlore.dev>
In-Reply-To: <237838.patch.73f69a43198d@nixpkgs.nixlore.dev>
References: <237838@nixpkgs.nixlore.dev> <237838.patch.73f69a43198d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237838#discussion_r1270926712
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
> @@ -42,68 +42,51 @@ services.postgresql.dataDir = "/data/postgresql";
> [...]
> +    upgradeFrom = {
> +      package = pkgs.postgresql_13;
> +
> +      # You may specify a different location of the old data directory
>  
> -The upgrade process is:
> +      # If you had configured it elsewhere. The default is
> +      # config.services.postgresql.dataDir

I think that this is slightly misleading: isn't `dataDir` the directory of the "current" postgresql? In this example it'd be `/var/lib/postgresql/15`. I think it be more helpful to explicitly state that by default `"/var/lib/postgresql/13"` is used here (i.e. the __old__ default data dir).
