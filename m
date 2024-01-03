From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vaultwarden: create backupDir using tmpfiles.d
Date: Wed, 03 Jan 2024 15:54:59 +0000
Message-ID: <259849.rc1440613041@nixpkgs.nixlore.dev>
In-Reply-To: <259849.patch.80ea6a21fb85@nixpkgs.nixlore.dev>
References: <259849@nixpkgs.nixlore.dev> <259849.patch.80ea6a21fb85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259849#discussion_r1440613041
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vaultwarden/backup.sh b/nixos/modules/services/security/vaultwarden/backup.sh
> @@ -1,8 +1,8 @@
>  #!/usr/bin/env bash
>  
>  # Based on: https://github.com/dani-garcia/vaultwarden/wiki/Backing-up-your-vault
> -if ! mkdir -p "$BACKUP_FOLDER"; then
> -  echo "Could not create backup folder '$BACKUP_FOLDER'" >&2
> +if [ ! -d "$BACKUP_FOLDER"]; then

```suggestion
if [ ! -d "$BACKUP_FOLDER" ]; then
```
missing a whitespace.
