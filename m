From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/backups/restic: handle cases when both dynamicFileFrom and paths are set
Date: Wed, 08 Nov 2023 01:51:25 +0000
Message-ID: <212087.c1800875958@nixpkgs.nixlore.dev>
In-Reply-To: <212087@nixpkgs.nixlore.dev>
References: <212087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212087#issuecomment-1800875958
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is inserting `--files-from=/run/<job>/includes` which doesn't exist in my config (I specify a path to scan). Jobs are broken as a result.
>
> I think
>
> ```
>  ExecStart = (optionals doBackup [ "${resticCmd} backup ${concatStringsSep " " (backup.extraBackupArgs ++ excludeFlags)} --files-from=${filesFromTmpFile}" ])
> ```
>
> needs to only include `files-from` when it is defined.

I think the actual correct fix is adding a `|| (backup.paths != null && backup.paths != [])` to the check of this Block:
https://github.com/NixOS/nixpkgs/blob/85f1ba3e51676fa8cc604a3d863d729026a6b8eb/nixos/modules/services/backup/restic.nix#L348-L362
so that the static paths are actually set.
