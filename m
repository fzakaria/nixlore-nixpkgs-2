From: "byrongibson" <byrongibson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: keychain on 23.11 unstable
Date: Fri, 28 Jul 2023 20:00:16 +0000
Message-ID: <245950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245950
X-GitHub-Login: byrongibson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build a 23.11 unstable derivation (flake-enabled in configuration.nix, but not using any flakes yet)
2. `nix-env -iA nixos.keychain`

Edit: I updated both personal and root nix-channel to nixos-unstable and rebuilt a new derivation with keychain included in configuration.nix, and that completes without error.

### Build log

```
> nix-env -iA nixos.keychain
warning: name collision in input Nix expressions, skipping '/home/bgibson/.nix-defexpr/channels_root/nixos'
suggestion: remove 'nixos' from either the root channels or the user channels
installing 'keychain-2.8.5'
these 4 paths will be fetched (1.86 MiB download, 10.93 MiB unpacked):
  /nix/store/4qrbfa42xyicny7vlgbbqxz07kcsjbx2-findutils-4.9.0
  /nix/store/r2p66d3sh6syxiq7gxv8l4h7d2y733jr-keychain-2.8.5
  /nix/store/s1xnsm86dy195fr4i4n984ivakrvjv9d-openssh-9.3p1
  /nix/store/pi05gf5p4p1p1j41p12sha27zgjfs767-procps-3.3.17
copying path '/nix/store/4qrbfa42xyicny7vlgbbqxz07kcsjbx2-findutils-4.9.0' from 'https://cache.nixos.org'...
copying path '/nix/store/s1xnsm86dy195fr4i4n984ivakrvjv9d-openssh-9.3p1' from 'https://cache.nixos.org'...
copying path '/nix/store/pi05gf5p4p1p1j41p12sha27zgjfs767-procps-3.3.17' from 'https://cache.nixos.org'...
copying path '/nix/store/r2p66d3sh6syxiq7gxv8l4h7d2y733jr-keychain-2.8.5' from 'https://cache.nixos.org'...
error: this derivation has bad 'meta.outputsToInstall'
```

### Additional context

Installing in nix-shell works:

```
>   nix-shell -p keychain

this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/vl6w8gzd2q1fvbkch9wpnjwwd370vq64-keychain-2.8.5
copying path '/nix/store/vl6w8gzd2q1fvbkch9wpnjwwd370vq64-keychain-2.8.5' from 'https://cache.nixos.org'...

[nix-shell:~]$ keychain --help

 * keychain 2.8.5 ~ http://www.funtoo.org
```

### Notify maintainers

@SuperSandro2000  

(@sigma listed on [search.nixos.org](https://search.nixos.org/packages?channel=unstable&show=keychain&from=0&size=50&sort=relevance&type=packages&query=keychain) as maintainer, but seems inactive on this repo)

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.13, NixOS, 23.11 (Tapir), 23.11pre507929.c9cf0708f00`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos"`
 - channels(bgibson): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Not sure why root channel is showing `nixos`, but...

```
> nix-channel --list
nixos https://channels.nixos.org/nixos-23.05

> sudo nix-channel --list
[sudo] password: 
nixos https://nixos.org/channels/nixos-unstable
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245950
