From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] nixos/sourcehut: updates, fixes, hardening
Date: Sun, 15 Aug 2021 21:34:33 +0000
Message-ID: <133984.rc689146323@nixpkgs.nixlore.dev>
In-Reply-To: <133984.rc688972137@nixpkgs.nixlore.dev>
References: <133984@nixpkgs.nixlore.dev> <133984.rc688972137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133984#discussion_r689146323
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
> @@ -94,105 +133,985 @@ in
> [...]
> +            default = "${cfg.python}/bin/hgsrht-hook-changegroup";
> +            defaultText = "\${cfg.python}/bin/hgsrht-hook-changegroup";
> +          };
> +          repos = mkOption {
> +            description = ''
> +              Path to mercurial repositories on disk.
> +              If changing the default, you must ensure that
> +              the hgsrht's user as read and write access to it.

AFAICS the [chowning done by systemd on StateDirectory=](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#RuntimeDirectory=) happens before `BindPaths=`are applied, hence if `repos` is changed from the default to some path outside `StateDirectory=` its ownership will be preserved.
