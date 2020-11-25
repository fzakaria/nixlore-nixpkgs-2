From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncoid: split in multiple systemd services and harden them
Date: Wed, 25 Nov 2020 06:34:05 +0000
Message-ID: <98455.rc530135894@nixpkgs.nixlore.dev>
In-Reply-To: <98455.rc523824361@nixpkgs.nixlore.dev>
References: <98455@nixpkgs.nixlore.dev> <98455.rc523824361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98455#discussion_r530135894
X-GitHub-Login: ju1m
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

Indeed, see also https://github.com/jimsalterjrs/sanoid/issues/532#issuecomment-697159696.
I've set `PrivateTmp=true` and also taken the time to find working values for the security options, based upon `systemd-analyze security syncoid-$NAME.service` and previous experiences like https://github.com/NixOS/nixpkgs/issues/98904 .
As always, it might still be too much hardening. Please bear with me.
