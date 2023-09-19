From: "NiklasGollenstede" <NiklasGollenstede@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/syncoid: enable N:N dataset mappings
Date: Tue, 19 Sep 2023 06:26:51 +0000
Message-ID: <236729.rc1329630660@nixpkgs.nixlore.dev>
In-Reply-To: <236729.patch.098dba42c16f@nixpkgs.nixlore.dev>
References: <236729@nixpkgs.nixlore.dev> <236729.patch.098dba42c16f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236729#discussion_r1329630660
X-GitHub-Login: NiklasGollenstede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
> @@ -138,21 +67,19 @@ in
> [...]
>          for available permissions.
>        '';
>      };
> 
>      localTargetAllow = mkOption {
>        type = types.listOf types.str;
> -      default = [ "change-key" "compression" "create" "mount" "mountpoint" "receive" "rollback" ];
> +      default = [ "change-key" "compression" "create" "destroy" "mount" "mountpoint" "receive" "rollback" ];

This is a rather significant change that is sneaking in here: \
`destroy` is ... well, destructive. Should I now pull backups from a compromized system, then it can (depending on the pull command, roll back everything to the first (likely long ago and empty) snapshot, erasing my backups (possibly recursively).
Before (AFAIK), it could only have reverted to the last locally present snapshot.

Bottom line, I think one should _really_ avoid setting the `delete` permission on the receiving side.
`delete` should therefore, I think, **not** be set by default (which should probably be documented here and maybe even be recommended against in the option's description).
(I use periodic, locally controlled services that do limited rollbacks in case receives get stuck).
