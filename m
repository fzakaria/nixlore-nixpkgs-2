From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncoid: split in multiple systemd services and harden them
Date: Sat, 24 Jul 2021 09:20:34 +0000
Message-ID: <98455.c886025929@nixpkgs.nixlore.dev>
In-Reply-To: <98455@nixpkgs.nixlore.dev>
References: <98455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98455#issuecomment-886025929
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@etu, oh, right, this is an important warning: syncoid [calls `ps`](https://github.com/jimsalterjrs/sanoid/blob/9c0a0e78226a31025743cda464801e18438b469e/syncoid#L1122) to detect whether there is already a `zfs receive` on the receiving dataset. This is caused by my recent addition of `ProcSubset=pid`:

```
$ sudo systemd-run --pipe -p DynamicUser=true -p ProcSubset=pid ps -Ao args=
Running as unit: run-u10883.service
Error: /proc must be mounted
  To mount /proc at boot you need an /etc/fstab line like:
      proc   /proc   proc    defaults
  In the meantime, run "mount proc /proc -t proc"
```
I am also relaxing `ProtectProc=invisible` back to `ProtectProc=default` to let `ps` have access to all the processes.
Thanks!
