From: "rldp" <rldp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: spacefm crashes on start
Date: Sun, 20 Dec 2020 08:28:24 +0000
Message-ID: <107242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107242
X-GitHub-Login: rldp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
spacefm segfaults on start with the following output:

> (spacefm:19318): SpaceFM-WARNING **: 09:13:31.241: No root settings found in /nix/store/6sbn15i4xc3dps57sh5x3w1bw2zbnq0a-spacefm-1.0.6/etc/spacefm/  Setting a root editor in Preferences should remove this warning on startup.   Otherwise commands run as root may present a security risk.
> Segmentation fault (core dumped)
> 

**To Reproduce**
invoke spacefm on the command line

**Expected behavior**
an up and running GUI program

**Screenshots**
see error message above

**Additional context**
I noticed that there is no spacefm.conf:

> $ file /nix/store/6sbn15i4xc3dps57sh5x3w1bw2zbnq0a-spacefm-1.0.6/etc/spacefm/spacefm.conf
> /nix/store/6sbn15i4xc3dps57sh5x3w1bw2zbnq0a-spacefm-1.0.6/etc/spacefm/spacefm.conf: broken symbolic link to /etc/spacefm/spacefm.conf

It makes no difference whether spacefm is installed via nix-env or configuration.nix.

**Notify maintainers**
@jagajaga 
@obadz

**Metadata**
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.81, NixOS, 21.03pre257780.e9158eca70a (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `"nixos-21.03pre257780.e9158eca70a"`
 - channels(oo): `"nixpkgs-21.03pre256644.b3193b24e44"`
 - nixpkgs: `/home/oo/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107242
