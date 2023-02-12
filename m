From: "imlonghao" <imlonghao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgmatic: Allow defining multiple configurations
Date: Sun, 12 Feb 2023 03:36:23 +0000
Message-ID: <214759.rc1103729458@nixpkgs.nixlore.dev>
In-Reply-To: <214759.rc1103671903@nixpkgs.nixlore.dev>
References: <214759@nixpkgs.nixlore.dev> <214759.rc1103671903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214759#discussion_r1103729458
X-GitHub-Login: imlonghao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgmatic.nix b/nixos/modules/services/backup/borgmatic.nix
> @@ -5,54 +5,71 @@ with lib;
> [...]
> +          sequence. Borg placeholders can be used. See the output of
> +          "borg help placeholders" for details. See ssh_command for
> +          SSH options like identity file or port. If systemd service
> +          is used, then add local repository paths in the systemd
> +          service file to the ReadWritePaths list.
> +        '';
> +        example = [
> +          "user@backupserver:sourcehostname.borg"

That's not an example domain, but a folder name instead.

Maybe we can update this list to an up-to-date version https://github.com/borgmatic-collective/borgmatic/commit/3be99de5b1eb189e0166d5dec8fbe5058fe85bf5

```
ssh://user@backupserver/./sourcehostname.borg
ssh://user@backupserver/./{fqdn}
/var/local/backups/local.borg
```
