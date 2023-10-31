From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/backups/restic: handle cases when both dynamicFileFrom and paths are set
Date: Tue, 31 Oct 2023 23:50:56 +0000
Message-ID: <212087.c1788188067@nixpkgs.nixlore.dev>
In-Reply-To: <212087@nixpkgs.nixlore.dev>
References: <212087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212087#issuecomment-1788188067
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is inserting `--files-from=/run/<job>/includes` which doesn't exist in my config (I specify a path to scan). Jobs are broken as a result.

I think
```
 ExecStart = (optionals doBackup [ "${resticCmd} backup ${concatStringsSep " " (backup.extraBackupArgs ++ excludeFlags)} --files-from=${filesFromTmpFile}" ])
```
needs to only include `files-from` when it is defined.
