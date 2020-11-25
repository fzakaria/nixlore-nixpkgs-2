From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncoid: split in multiple systemd services and harden them
Date: Wed, 25 Nov 2020 05:43:28 +0000
Message-ID: <98455.rc530120475@nixpkgs.nixlore.dev>
In-Reply-To: <98455.rc520241969@nixpkgs.nixlore.dev>
References: <98455@nixpkgs.nixlore.dev> <98455.rc520241969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98455#discussion_r530120475
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
> @@ -170,47 +181,56 @@ in {
> [...]
> +              ]) (localPoolName c.source) ++
> +              map (pool: lib.escapeShellArgs [
> +                "+/run/booted-system/sw/bin/zfs" "allow"
> +                cfg.user "create,mount,receive,rollback" pool
> +              ]) (localPoolName c.target);
> +            serviceConfig.User = cfg.user;
> +            serviceConfig.Group = cfg.group;
> +            serviceConfig.Restart = mkDefault "on-failure";

Ok, I've removed `Restart=` and `RestartSec=`, but I do not have enough monitoring perspective to know if this is suitable or not like that.
