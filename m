From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rrsync: perl replaced with python since rsync 3.2.4
Date: Mon, 11 Jul 2022 12:29:41 +0000
Message-ID: <181096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181096
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Since [rsync v3.2.4](https://download.samba.org/pub/rsync/NEWS#3.2.4), `rrsync` (helper utility for chroot'ed rsync) relies on `python3` instead of `perl`. This was not changed [in the derivation](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/sync/rsync/rrsync.nix), making it use the `/usr/bin/env python3` shebang.

As the default sshd configuration has no `python3` in its path, this obviously fails to work.

### Steps To Reproduce
```
$ nix-shell --pure -p rrsync --command "rrsync --help"
/usr/bin/env: 'python3': No such file or directory
```

### Expected behavior
rrsync should be able to run.

### Additional context

I'll probably try and fix it in around ~8 hours, if nobody else solves this before.

Also from the release notes:
> If the rrsync script is installed, its package should be changed to depend on python3 and the (suggested but not mandatory) python3 braceexpand lib.

### Notify maintainers
@ehmry @kampfschlaefer

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.25, NixOS, 22.11 (Raccoon), 22.11.20220618.e0a4226`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181096
