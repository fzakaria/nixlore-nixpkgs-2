From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suggested Ceph package improvements
Date: Thu, 30 Dec 2021 23:48:40 +0000
Message-ID: <147801.c1003214861@nixpkgs.nixlore.dev>
In-Reply-To: <147801@nixpkgs.nixlore.dev>
References: <147801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147801#issuecomment-1003214861
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found another problem, added to issue description:


* [ ] `mount -t ceph` (kernel mounter) has a problem where it loses its `pkgs.kmod` (it needs `modprobe` on `PATH`)
  * The nix `ceph` package overrides the hardcode of `/sbin/modprobe` to just `mount` [here](https://github.com/NixOS/nixpkgs/blob/47e6b33a616764cfea2ad56c372b50a0d37bcdbc/pkgs/tools/filesystems/ceph/default.nix#L178).
  * But when `mount -t ceph` is invoked with proper `PATH`, it invokes `mount.ceph` without any environment variables, thus losing `PATH` (that happens [here](https://github.com/ceph/ceph/blob/a2f5a3c1dbfa4dce41e25da4f029a8fdb8c8d864/src/common/module.c#L76), calling `system()` [here](https://github.com/ceph/ceph/blob/a2f5a3c1dbfa4dce41e25da4f029a8fdb8c8d864/src/common/module.c#L41)). I suspect this is because `mount` is a SUID program and clears its `PATH` for security, but I couldn't find a reference for that fact. We may need to explain that somewhere, and perhaps make `modprobe` available in general if we want `mount -t ceph` to work, or undo the overriding to call `modprobe` from PATH and put in a full path to `"${pkgs.kmod}/bin/modprobe"` (which will imply more frequent `ceph` package rebuilds).

Example issue:

```
# mount -t ceph 10.1.3.4:/ /mycephmount -o name=admin,secretfile=/etc/ceph/ceph.mount.secret
sh: line 1: modprobe: command not found
failed to load ceph kernel module (127)
```

When that happens, `mount` hangs for a long time and is unkillable, namely in this syscall (as shown by `strace`):

```
mount("10.1.3.4:/", "/mycephmount", "ceph", 0, "name=admin,key=client.admin"
```
