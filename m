From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KVM/qemu/libvirt: image ownership problems? "Could not reopen file: permission denied"
Date: Sun, 02 Jan 2022 01:52:54 +0000
Message-ID: <97844.c1003650187@nixpkgs.nixlore.dev>
In-Reply-To: <97844@nixpkgs.nixlore.dev>
References: <97844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97844#issuecomment-1003650187
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the same error, except I'm using `virtualisation.libvirtd.qemu.runAsRoot = false;`, so the permissions of the file are getting changed to `qemu-libvirtd:qemu-libvirtd` instead.

I am part of the `kvm`, `libvirtd` and `qemu-libvirtd` group, if that matters.

I found a temporary fix by adjusting ACL permissions :
```sh
doas setfacl -m u:qemu-libvirtd:rx /home/user
```
However, it seems ACL permissions resets when I apply a new Nix configuration.
```sh
❯ doas getfacl -e /home/wyndon
getfacl: Removing leading '/' from absolute path names
# file: home/wyndon
# owner: wyndon
# group: users
user::rwx
user:qemu-libvirtd:r-x		#effective:r-x <--------- permissions applied
user:nobody:--x			#effective:--x
group::---			#effective:---
mask::r-x
other::---

❯ doas nixos-rebuild test --flake '.#astronaut'
### skipping irrelevant output
setting up /etc...
reloading user units for wyndon...
setting up tmpfiles

❯ doas getfacl -e /home/wyndon
getfacl: Removing leading '/' from absolute path names
# file: home/wyndon
# owner: wyndon
# group: users
user::rwx
user:qemu-libvirtd:r-x		#effective:--- <--------- not effective anymore
user:nobody:--x			#effective:---
group::---			#effective:---
mask::---
other::---
```
System info:
```sh
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.7-xanmod1-tt, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - nixpkgs: `/nix/store/jl396lpnvdhlmcrpd20173dvhf6knn6v-source`
```
