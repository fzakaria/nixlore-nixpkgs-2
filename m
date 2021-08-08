From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] RFC: nixos/borgbackup: run as DynamicUser
Date: Sun, 08 Aug 2021 21:20:52 +0000
Message-ID: <120571.rc684830673@nixpkgs.nixlore.dev>
In-Reply-To: <120571.rc663340606@nixpkgs.nixlore.dev>
References: <120571@nixpkgs.nixlore.dev> <120571.rc663340606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120571#discussion_r684830673
X-GitHub-Login: mweinelt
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

That is the section for when a user is given. I've added the `borgbackup` user to the DynamicUser section below.
