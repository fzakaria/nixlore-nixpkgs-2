From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: Add option for inhibiting sleep
Date: Thu, 01 Dec 2022 16:10:12 +0000
Message-ID: <198239.rc1037306330@nixpkgs.nixlore.dev>
In-Reply-To: <198239.rc1037136315@nixpkgs.nixlore.dev>
References: <198239@nixpkgs.nixlore.dev> <198239.rc1037136315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198239#discussion_r1037306330
X-GitHub-Login: RaitoBezarius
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

Right, sorry for making you explain all of this :'( (but thank you for the amazing comment!)
