From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zerotierone fails to build
Date: Tue, 20 Sep 2022 10:13:23 +0000
Message-ID: <192056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192056
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build *zerotierone*

```
$ nix store gc
$ NIXPKGS_ALLOW_UNFREE=1 nix build nixpkgs#zerotierone --impure --rebuild
```

### Build log
```
error: builder for '/nix/store/mpfgs3pwvqxb1hf87vz3l5mj6far10x5-zerotierone-1.10.1-vendor.tar.gz.drv' failed with exit code 101;
       last 10 log lines:
       >     Updating git repository `https://github.com/glimberg/rust-jwt`
       > error: failed to sync
       >
       > Caused by:
       >   failed to load pkg lockfile
       >
       > Caused by:
       >   no matching package named `base64` found
       >   location searched: registry `crates-io`
       >   required by package `zeroidc v0.1.0 (/build/zeroidc)`
       For full logs, run 'nix log /nix/store/mpfgs3pwvqxb1hf87vz3l5mj6far10x5-zerotierone-1.10.1-vendor.tar.gz.drv'.
error: 1 dependencies of derivation '/nix/store/r14sjssizanrzys1mkfj3ky5j3dx8hc5-zerotierone-1.10.1.drv' failed to build
```

### Additional context

The issue may not be reproducible before the garbage collection.

### Notify maintainers

@sjmackenzie @zimbatm @ehmry @obadz @danielfullmer

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 5.19.5, NixOS, 22.11 (Raccoon)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos-22.05pre347261.6d8215281b2"`
 - channels(weijia): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/192056
