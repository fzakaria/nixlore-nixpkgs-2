From: "praduca" <praduca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixos-rebuild + os-prober + ZFS undesirable behaviour
Date: Fri, 18 Jun 2021 05:43:38 +0000
Message-ID: <127300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127300
X-GitHub-Login: praduca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When changing the system configuration with nixos-rebuild, osprober lists (at least for zfs volumes) any windows installed as VM on a zfs volume. This is correct behaviour, because osprober just list installed systems on any accessible disks.
The problem is that this vm ends up being listed on GRUB as a bare metal install (don't know if this is dangerous, but it is very confusing if you have a real windows install...

Steps to reproduce the behavior:
1. install create a Windows or other OS vm  using a ZFS volume as disk
2. enable osprober
3. run `nixos-rebuild switch`

**Expected behavior**
The output of osprober should be filtered for dynamically attached  disk images 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
- system: `"x86_64-linux"`
 - host os: `Linux 5.10.43, NixOS, 21.05.961.1f91fd10406 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(flavio): `""`
 - channels(root): `"nixos-21.05.961.1f91fd10406"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127300
