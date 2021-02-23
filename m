From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu: fix wrong localstatedir
Date: Tue, 23 Feb 2021 10:06:36 +0000
Message-ID: <114017.c784058218@nixpkgs.nixlore.dev>
In-Reply-To: <114017@nixpkgs.nixlore.dev>
References: <114017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114017#issuecomment-784058218
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm testing this with simplified version of the test from https://github.com/NixOS/nixpkgs/issues/113909#issuecomment-783412094 w/o `serviceConfig.ExecStart` wrapper and getting 

```
qemu-ga[748]: 1614073191.10500: critical: unable to create state file at path /var/run/run/qga.state
```

Looking at code I'm no wiser what is happening but found a [socket activation example](https://github.com/qemu/qemu/commit/26de229657b943b7a59ad79c387506f6f33ff963) in one of the older commits which might be worth integrating.

It might be easier to avoid fiddling with `CONFIG_QEMU_LOCALSTATEDIR` and just pass flags via `ExecStart` but fixing the root cause would possibly fix two other uses of it in `tools/virtiofsd/fuse_virtio.c` and `scsi/qemu-pr-helper.c` (via `qemu_get_local_state_pathname` pathname).
