From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] RFC: nixos/borgbackup: run as DynamicUser
Date: Sat, 03 Jul 2021 09:06:46 +0000
Message-ID: <120571.rc663340606@nixpkgs.nixlore.dev>
In-Reply-To: <120571.patch.a2bfcf153966@nixpkgs.nixlore.dev>
References: <120571@nixpkgs.nixlore.dev> <120571.patch.a2bfcf153966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120571#discussion_r663340606
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -70,16 +59,25 @@ let
> [...]
>        description = "BorgBackup job ${name}";
>        path = with pkgs; [
>          borgbackup openssh
>        ];
>        script = mkBackupScript cfg;
> -      serviceConfig = {
> +      serviceConfig = optionalAttrs (!isNull cfg.user) {
>          User = cfg.user;

This should be `"borg"` if using a dynamic user so systemd assigns a nice name to that user.
