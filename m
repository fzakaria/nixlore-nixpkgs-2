From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vaultwarden: create backupDir using tmpfiles.d
Date: Wed, 03 Jan 2024 09:25:38 +0000
Message-ID: <259849.c1875065154@nixpkgs.nixlore.dev>
In-Reply-To: <259849@nixpkgs.nixlore.dev>
References: <259849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259849#issuecomment-1875065154
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `backupDir` is already being created by
> 
> https://github.com/NixOS/nixpkgs/blob/231237cf00b7a82500ba76aa5cfff7b2b1ef8fd7/nixos/modules/services/security/vaultwarden/backup.sh#L4
> , Shall we drop these lines? I see that a benefit of the new approach is now we can write to folders where we used to have no permissions to. Don't worry about the ownership:
> 
> ```
>        d
>            Create a directory. The mode and ownership will be adjusted if specified
> ```
> 
> Also please use the new structured tmpfiles.d options under `systemd.tmpfiles.settings`.

I have implemented both suggestions.

Instead of removing the check in `backup.sh` completely, I made it check if the backup folder exists.
