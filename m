From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncoid: split in multiple systemd services and harden them
Date: Sun, 15 Nov 2020 22:36:08 +0000
Message-ID: <98455.rc523824361@nixpkgs.nixlore.dev>
In-Reply-To: <98455.patch.d05a1ab1e4c2@nixpkgs.nixlore.dev>
References: <98455@nixpkgs.nixlore.dev> <98455.patch.d05a1ab1e4c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98455#discussion_r523824361
X-GitHub-Login: lopsided98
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

We need to set `PrivateTmp = true`, otherwise different commands that have the same destination host and run in parallel end up using the same SSH control socket. When one command finishes, it kills the connection of any others using the same socket.
