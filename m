From: "Pascal-Vtx" <Pascal-Vtx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LXD is not using nftables
Date: Thu, 10 Mar 2022 13:56:00 +0000
Message-ID: <163565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163565
X-GitHub-Login: Pascal-Vtx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Since NixOS 21.11, nf_tables is used for iptables instead of xtables .

LXD has two firewall drivers ( nftables and xtables )  but fails to detect nftables because the 'nft' command is missing in its environnement. As a fallback the xtables drivers is used.

### Steps To Reproduce
Steps to reproduce the behavior:
1. start LXD daemon with the --debug option
2. check the logs for the Firewall detection messages

```
Mar 10 11:59:07 nixos lxd[104034]: t=2022-03-10T11:59:07+0100 lvl=dbug msg="Firewall detected \"nftables\" incompatibility: Backend command \"nft\" missing"
Mar 10 11:59:07 nixos lxd[104034]: t=2022-03-10T11:59:07+0100 lvl=dbug msg="Firewall detected \"xtables\" incompatibility: Backend command \"iptables\" is an nftables shim"
Mar 10 11:59:07 nixos lxd[104034]: t=2022-03-10T11:59:07+0100 lvl=warn msg="Firewall failed to detect any compatible driver, falling back to \"xtables\" (but some features may not work as expected due to: Backend command \"iptables\" is an nftables shim)"
Mar 10 11:59:07 nixos lxd[104034]: t=2022-03-10T11:59:07+0100 lvl=info msg="Firewall loaded driver" driver=xtables
```

### Expected behavior

LXD should use its nftables driver.

```
Mar 10 12:10:38 nixos lxd[124616]: t=2022-03-10T12:10:38+0100 lvl=info msg="Firewall loaded driver" driver=nftables
```

### Additional context

I think that adding pkgs.nftables  alongside  iptables to the lxd wrapper should be a solution.

https://github.com/NixOS/nixpkgs/blob/8a0e1481346aeb374777aab0ea1f3fa50b934f3e/pkgs/tools/admin/lxd/default.nix#L40

### Notify maintainers

@fpletz 
@wucke13 
@marsam

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.102, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.336340.2ebb6c1e5ae"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/163565
