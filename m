From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncoid: split in multiple systemd services and harden them
Date: Tue, 10 Nov 2020 03:30:54 +0000
Message-ID: <98455.rc520263925@nixpkgs.nixlore.dev>
In-Reply-To: <98455.patch.d05a1ab1e4c2@nixpkgs.nixlore.dev>
References: <98455@nixpkgs.nixlore.dev> <98455.patch.d05a1ab1e4c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98455#discussion_r520263925
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
> @@ -170,47 +181,56 @@ in {
> [...]
> -        };
> -        startAt = cfg.interval;
> -      };
> +      systemd.services = mapAttrs' (name: c:
> +        nameValuePair "syncoid-${escapeUnitName name}" (mkMerge [
> +          {
> +            description = "Syncoid ZFS synchronization from ${c.source} to ${c.target}";
> +            script = lib.escapeShellArgs ([ "${pkgs.sanoid}/bin/syncoid" ]

This could use `ExecStart` instead since there is only one command now. It makes debugging slightly easier.
