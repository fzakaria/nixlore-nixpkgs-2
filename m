From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to resume from hibernate with systemd initrd using btrfs
Date: Wed, 26 Jul 2023 22:33:12 +0000
Message-ID: <213122.c1652627201@nixpkgs.nixlore.dev>
In-Reply-To: <213122@nixpkgs.nixlore.dev>
References: <213122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213122#issuecomment-1652627201
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I've hit this (or a similar) issue while trying to use systemd boot (for TPM features) on ZFS.

```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.13, NixOS, 23.11 (Tapir), 23.11.20230725.ef99fa5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
It looks like systemd hasn't had a release since the fix was merged, are we sure it's already in `nixpkgs`?

Also, I'm using a `tmpfs` as my root, which I assume is why the mentioned workaround isn't working, any other easy ways around this?

I have LVM on LUKS with two `vgs`, one for the ZFS pool and the other for swap.
