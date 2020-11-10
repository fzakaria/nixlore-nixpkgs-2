From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncoid: split in multiple systemd services and harden them
Date: Tue, 10 Nov 2020 02:16:05 +0000
Message-ID: <98455.rc520241969@nixpkgs.nixlore.dev>
In-Reply-To: <98455.patch.d05a1ab1e4c2@nixpkgs.nixlore.dev>
References: <98455@nixpkgs.nixlore.dev> <98455.patch.d05a1ab1e4c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98455#discussion_r520241969
X-GitHub-Login: lopsided98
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

I don't think this is a good default. With the default `StartLimit` settings, persistent failures cause the service to be restarted in a loop forever and never marked as failed. This prevents me from getting a notification that my backups are failing. If users want restarting they can easily configure it themselves with `StartLimit` settings appropriate for their use case.
