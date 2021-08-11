From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/{syncoid,sanoid}: Improve ZFS permission delegation
Date: Wed, 11 Aug 2021 16:40:07 +0000
Message-ID: <131118.c896979687@nixpkgs.nixlore.dev>
In-Reply-To: <131118@nixpkgs.nixlore.dev>
References: <131118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131118#issuecomment-896979687
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@misuzu
> I've tried reverting all recent changes, including #98455, but it still failed with the same `status=2/INVALIDARGUMENT` error. I guess I'll just try something else instead of sanoid/syncoid.

The `INVALIDARGUMENT` name is a "code" for exit status `2`, but I guess it may not actually be due to an invalid argument but just any other kind of failure.
Looking at [`syncoid` line 817](https://github.com/jimsalterjrs/sanoid/blob/9c0a0e78226a31025743cda464801e18438b469e/syncoid#L817) it looks like the error comes directly from the `$synccmd` command (printed in the `CRITICAL ERROR` log message).
The last command in the pipe (`zfs receive`) is (likely) the one controlling that return code, but note that if it's `1`, [`syncoid` changes it into `2`](https://github.com/jimsalterjrs/sanoid/blob/9c0a0e78226a31025743cda464801e18438b469e/syncoid#L818).

> This is something different. I've stored output of zfs send to a file, transferred this file to the remote server and tried zfs receive on it using unprivileged account and root. zfs receive doing its thing just fine in both cases, but exits with exit code 1 on unprivileged account. There aren't any error messages even with -v option.

`zfs receive` exiting with code 1 on unprivileged account does not sound ok, could you double-check it received correctly the snapshots using `zfs list -t snapshot`?
Also, check `zfs allow`, I'm using something like that on the remote host, for the dedicated user `backup`, to send backups from `rpool` datasets (snapshots being taken by `sanoid`) and to receive backups into `rpool/backup` (snapshots being pruned by `sanoid`):
```
system.activationScripts.backup = ''
  /run/booted-system/sw/bin/zfs allow -u ${users.backup.name} bookmark,hold,send rpool
  /run/booted-system/sw/bin/zfs allow -u ${users.backup.name} receive,create,mount,rollback rpool/backup
'';
```
Also, it shouldn't be that because by default it has `a+rw`, but check nonetheless that the user is granted read and write access to `/dev/zfs`.

Concerning bind mounting to access an `sshKey` outside of `/run`, we should use `systemd`'s `LoadCredential=` but it fails when `ExecStartPre=` are also used like here. It should be fixed by https://github.com/systemd/systemd/pull/18308 but NixOS [currently uses `systemd` v247.6](https://github.com/NixOS/nixpkgs/blob/10bb036486138341e4c760c4c98ddadef56fff7b/pkgs/os-specific/linux/systemd/default.nix#L116) which doesn't have this fix.
In the meantime the module option `service` (either the one shared or the one specific to each systemd service) can be used to add `BindReadOnlyMounts=`.
