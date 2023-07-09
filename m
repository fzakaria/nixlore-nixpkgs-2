From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgradeFrom` option
Date: Sun, 09 Jul 2023 13:28:00 +0000
Message-ID: <237838.rc1257483421@nixpkgs.nixlore.dev>
In-Reply-To: <237838.patch.73f69a43198d@nixpkgs.nixlore.dev>
References: <237838@nixpkgs.nixlore.dev> <237838.patch.73f69a43198d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237838#discussion_r1257483421
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
> @@ -42,68 +42,46 @@ services.postgresql.dataDir = "/data/postgresql";
> [...]
> +
> +    upgradeFrom = {
> +      package = pkgs.postgresql_13;
>  
> -The upgrade process is:
> +      # You may specify a different location of the old data directory
> +      # If you had configured it elsewhere. The default is
> +      # /var/lib/postgresql/${config.services.postgresql.upgradeFrom.package.psqlSchema}

```suggestion
      # If you had configured it elsewhere. The default is config.services.postgresql.dataDir
```
