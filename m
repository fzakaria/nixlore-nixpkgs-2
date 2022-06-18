From: "dcarosone" <dcarosone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: amazonImageZfs fails to build with memory exhaustion
Date: Sat, 18 Jun 2022 04:06:51 +0000
Message-ID: <178095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178095
X-GitHub-Login: dcarosone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Building an Amazon AMI with zfs root fails with `nixos-install` inside the vm getting an error trying to allocate memory partway through building the new store.

It isn’t surprising that a zfs-using system needs more memory when doing intensive filesystem writes.  Unfortunately I don't know how to adjust the config (other than globally in a nixpkgs fork) for how much memory to give the vm.

### Steps to reproduce

    $ nix-build /data/foss/nixpkgs/nixos/release.nix -A amazonImageZfs.x86_64-linux
    
    …
    error: reading directory '/nix/store/4l99mg8j2c3bqjlc10ncdfcq5vaazxb9-nixos-22.11pre130979.gfedcba/nixos/pkgs/tools/misc/tagref': Cannot allocate memory

(the specific package or failure point varies a little on each run based on random timings and resource usage)

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.46, NixOS, 22.11 (Raccoon), 22.11pre385637.3d7435c638b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"nixos"`
 - channels(dan): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/178095
