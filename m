From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] RFC: nixos/borgbackup: run as DynamicUser
Date: Sun, 25 Apr 2021 04:53:41 +0000
Message-ID: <120571.rc619749919@nixpkgs.nixlore.dev>
In-Reply-To: <120571.patch.a2bfcf153966@nixpkgs.nixlore.dev>
References: <120571@nixpkgs.nixlore.dev> <120571.patch.a2bfcf153966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120571#discussion_r619749919
X-GitHub-Login: Mic92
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

post hooks are also used for monitoring. Is there a way to still get `exitStatus` in this case? I currently do this: https://github.com/Mic92/dotfiles/blob/e22911ae4d929bc91316a2c4a4112ad175b5bc77/nixos/matchbox/modules/borgbackup.nix#L34
Is ExecStopPost executed in both the error and success case?
