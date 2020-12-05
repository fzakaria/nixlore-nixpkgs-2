From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncoid: split in multiple systemd services and harden them
Date: Sat, 05 Dec 2020 00:59:13 +0000
Message-ID: <98455.rc536467417@nixpkgs.nixlore.dev>
In-Reply-To: <98455.rc523824361@nixpkgs.nixlore.dev>
References: <98455@nixpkgs.nixlore.dev> <98455.rc523824361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98455#discussion_r536467417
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

The hardening doesn't cause any problems for me, although as always it is definitely an increased maintenance burden that requires in depth systemd knowledge to understand. I'd like to get someone else's opinion, although it seems to be nearly impossible to find reviewers for sanoid/syncoid PRs for some reason.
