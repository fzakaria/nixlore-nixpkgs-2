From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] RFC: nixos/borgbackup: run as DynamicUser
Date: Sun, 25 Apr 2021 14:45:46 +0000
Message-ID: <120571.rc619827202@nixpkgs.nixlore.dev>
In-Reply-To: <120571.rc619749919@nixpkgs.nixlore.dev>
References: <120571@nixpkgs.nixlore.dev> <120571.rc619749919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120571#discussion_r619827202
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -78,8 +76,13 @@ let
>        ];
>        script = mkBackupScript cfg;
>        serviceConfig = {
> -        User = cfg.user;
> -        Group = cfg.group;
> +        ExecStartPre = "+${pkgs.writeShellScript "borgbackup-pre-${name}" cfg.preHook}";
> +        ExecStopPost = "+${pkgs.writeShellScript "borgbackup-post-${name}" cfg.postHook}";

Documented here: https://www.freedesktop.org/software/systemd/man/systemd.exec.html#%24EXIT_CODE
