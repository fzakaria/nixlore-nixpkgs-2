From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgradeFrom` option
Date: Fri, 21 Jul 2023 17:45:09 +0000
Message-ID: <237838.rc1270930706@nixpkgs.nixlore.dev>
In-Reply-To: <237838.patch.73f69a43198d@nixpkgs.nixlore.dev>
References: <237838@nixpkgs.nixlore.dev> <237838.patch.73f69a43198d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237838#discussion_r1270930706
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
> @@ -42,68 +42,51 @@ services.postgresql.dataDir = "/data/postgresql";
> [...]
> +The next `nixos-rebuild switch` will restart the postgresql systemd service and do the upgrade during pre-start.
> +Subsequent restarts of the systemd postgresql service will not attempt another upgrade.
> +The previous data directory is kept intact and the upgraded state will be in `config.services.postgresql.dataDir`.
>  
> -         ```
> -         $ ./analyze_new_cluster.sh
> -         ```
> +`pg_upgrade` also provides the following means of removing the old state. The `upgradeFrom` postgresql option does not do this by default.

From the old upgrade example it was obvious where the script to delete the cluster is, but IMHO it's not 100% clear now. Could you also make this clear below?
