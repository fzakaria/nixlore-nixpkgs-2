From: "jacob-pascual" <jacob-pascual@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: Add option for inhibiting sleep
Date: Thu, 01 Dec 2022 15:58:59 +0000
Message-ID: <198239.rc1037293863@nixpkgs.nixlore.dev>
In-Reply-To: <198239.rc1037136315@nixpkgs.nixlore.dev>
References: <198239@nixpkgs.nixlore.dev> <198239.rc1037136315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198239#discussion_r1037293863
X-GitHub-Login: jacob-pascual
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -19,7 +19,8 @@ let
>      concatStringsSep " "
>        (mapAttrsToList (x: y: "--keep-${x}=${toString y}") cfg.prune.keep);
>  
> -  mkBackupScript = cfg: ''
> +  mkBackupScript = name: cfg: pkgs.writeShellScript "${name}-script" (''
> +    set -e

Are you referring to `set -x`, which is used to e.g. echo commands as they are executed? [`set -e`](https://www.gnu.org/software/bash/manual/html_node/The-Set-Builtin.html) instead has a behavior effect on the script:

> -e
>
>    Exit immediately if a pipeline (see [Pipelines](https://www.gnu.org/software/bash/manual/html_node/Pipelines.html)), which may consist of a single simple command (see [Simple Commands](https://www.gnu.org/software/bash/manual/html_node/Simple-Commands.html)), a list (see [Lists of Commands](https://www.gnu.org/software/bash/manual/html_node/Lists.html)), or a compound command (see [Compound Commands](https://www.gnu.org/software/bash/manual/html_node/Compound-Commands.html)) returns a non-zero status.

`set -e` is not provided by `pkgs.writeShellScript` by default, whereas `set -e` is provided by default by `systemd.services.<name>.script` [via `makeJobScript`](https://github.com/NixOS/nixpkgs/blob/596a8e828c5dfa504f91918d0fa4152db3ab5502/nixos/lib/systemd-lib.nix#L263). I added this so that we continue to run the backup script with `-e` (i.e. refactoring), although I did not check whether it makes a difference in every case.
