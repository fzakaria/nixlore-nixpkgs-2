From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to mount NFSv4 folders in TCP mode over IPv6.
Date: Mon, 18 Jan 2021 03:56:11 +0000
Message-ID: <109693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109693
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I am unable to mount a folder via NFSv4 via the (default) TCP mode over IPv6.

**To Reproduce**
Steps to reproduce the behavior:
1. Run something like `mount -t nfs4 <server>:<mountpoint> /mnt` where the \<server\> is either an IPv6 literal or a dns name with an AAAA record.
2. Run `ls /mnt` and get error: `ls: reading directory '/mnt': Input/output error`
3. Check `dmesg` and notice error: `NFS4: Couldn't follow remote path`

Additional debugging steps:
1. Add the `-o vers=4.1,tcp` mount options to the mount command to get additional error messages: `mount.nfs: Failed to resolve server <server>: No address associated with hostname` (if using a dns host name) or `Address family for hostname not supported` if using an IPv6 literal address

**Additional context**
Strangely, enabling UDP support for NFSv4 on the NFS server and mounting using no extra mount options with an IPv6 address works just fine. Only mounting over TCP/IPv6 is borked.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.16, NixOS, 20.09.2635.f5f66148b28 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.2635.f5f66148b28, home-manager-20.09, sops-nix"`
 - channels(tristan): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109693
