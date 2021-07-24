From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncoid: split in multiple systemd services and harden them
Date: Sat, 24 Jul 2021 06:45:24 +0000
Message-ID: <98455.c886009286@nixpkgs.nixlore.dev>
In-Reply-To: <98455@nixpkgs.nixlore.dev>
References: <98455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98455#issuecomment-886009286
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ju1m 

I've tested this, it seems to work, but some of the locking down seems to cause warnings (not errors though).

```
Jul 24 08:42:26 fenchurch zed[30343]: eid=179 class=history_event pool='zroot'
Jul 24 08:42:27 fenchurch syncoid[30341]: WARN: lzop not available on source ssh:-S /tmp/syncoid-root@vps05.elis.nu-1627108946 root@vps05.elis.nu- sync will continue without compression.
Jul 24 08:42:27 fenchurch syncoid[30341]: WARN: mbuffer not available on source ssh:-S /tmp/syncoid-root@vps05.elis.nu-1627108946 root@vps05.elis.nu - sync will continue without source buffering.
Jul 24 08:42:28 fenchurch syncoid[30383]: Error: /proc must be mounted
Jul 24 08:42:28 fenchurch syncoid[30383]:   To mount /proc at boot you need an /etc/fstab line like:
Jul 24 08:42:28 fenchurch syncoid[30383]:       proc   /proc   proc    defaults
Jul 24 08:42:28 fenchurch syncoid[30383]:   In the meantime, run "mount proc /proc -t proc"
Jul 24 08:42:28 fenchurch syncoid[30341]: NEWEST SNAPSHOT: autosnap_2021-07-24_06:30:07_frequently
Jul 24 08:42:28 fenchurch syncoid[30393]: Error: /proc must be mounted
Jul 24 08:42:28 fenchurch syncoid[30393]:   To mount /proc at boot you need an /etc/fstab line like:
Jul 24 08:42:28 fenchurch syncoid[30393]:       proc   /proc   proc    defaults
Jul 24 08:42:28 fenchurch syncoid[30393]:   In the meantime, run "mount proc /proc -t proc"
```

This is not the case when pushing the snapshots to a remote host, only when pulling snapshots from a remote host.
