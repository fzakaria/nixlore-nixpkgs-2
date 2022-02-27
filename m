From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/installer: add kexec-boot
Date: Sun, 27 Feb 2022 10:05:08 +0000
Message-ID: <161253.c1053452920@nixpkgs.nixlore.dev>
In-Reply-To: <161253@nixpkgs.nixlore.dev>
References: <161253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161253#issuecomment-1053452920
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried adding this to `nixosTests.kexec`, but it seems the netboot profile is somehow incompatible being kexec-ed into - mostly because of some disk layout differences/missing fsck in initrd.

I pushed what I have to this PR, right now it fails like this:

```
node1 # ash: write error: No space left on device
node1 # checking /dev/vda...
node1 # fsck (busybox 1.34.1)
node1 # [fsck.auto (1) -- ] fsck.auto -a /dev/vda
node1 # fsck: fsck.auto: No such file or directory
node1 # mounting /dev/vda on /...
node1 # mount: can't find /mnt-root/ in /etc/fstab
```

This might be an overly-eager-on-fsck initrd, or some different behaviour due to `/dev/vda` now containing filesystems, I don't know. Any eyes on this appreciated :-)
