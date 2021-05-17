From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgbackup: Document wrapper script and show excludes file path
Date: Mon, 17 May 2021 09:09:44 +0000
Message-ID: <107938.rc633361437@nixpkgs.nixlore.dev>
In-Reply-To: <107938.patch.5f2f9e297f9c@nixpkgs.nixlore.dev>
References: <107938@nixpkgs.nixlore.dev> <107938.patch.5f2f9e297f9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107938#discussion_r633361437
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.xml b/nixos/modules/services/backup/borgbackup.xml
> @@ -117,18 +117,27 @@ ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAID78zmOyA+5uPG4Ot0hfAy+sLDPU1L4AiIoRYEIVbbQ/
> [...]
> +<prompt># </prompt> nixos-rebuild switch
>  ...restarting the following units: polkit.service
> -> systemctl restart borgbackup-job-backupToLocalServer
> -> sleep 10
> -> systemctl restart borgbackup-job-backupToLocalServer
> -> export BORG_PASSPHRASE=topSecrect
> -> borg list --rsh='ssh -i /run/keys/id_ed25519_my_borg_repo' borg@nixos:.
> +<prompt># </prompt> systemctl restart borgbackup-job-backupToLocalServer

```suggestion
<prompt># </prompt> systemctl start borgbackup-job-backupToLocalServer
```
Why restart?
