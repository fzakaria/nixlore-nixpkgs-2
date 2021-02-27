From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncoid: split in multiple systemd services and harden them
Date: Sat, 27 Feb 2021 08:40:28 +0000
Message-ID: <98455.rc584090375@nixpkgs.nixlore.dev>
In-Reply-To: <98455.rc523824361@nixpkgs.nixlore.dev>
References: <98455@nixpkgs.nixlore.dev> <98455.rc523824361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98455#discussion_r584090375
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
> @@ -170,47 +181,56 @@ in {
> [...]
> +                "+/run/booted-system/sw/bin/zfs" "allow"
> +                cfg.user "hold,send" pool
> +              ]) (localPoolName c.source) ++
> +              map (pool: lib.escapeShellArgs [
> +                "+/run/booted-system/sw/bin/zfs" "allow"
> +                cfg.user "create,mount,receive,rollback" pool
> +              ]) (localPoolName c.target);
> +            serviceConfig.User = cfg.user;

I'm trying out sanoid/syncoid, hopefully I'll have the experience in a few weeks to have actual opinions. I'll try to remember this (and other PRs) -- but feel free to ping me if it's still stuck in a while.
