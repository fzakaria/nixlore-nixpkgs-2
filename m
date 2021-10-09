From: "tengkuizdihar" <tengkuizdihar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Scout Runtime is not building correctly
Date: Sat, 09 Oct 2021 01:05:38 +0000
Message-ID: <141053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141053
X-GitHub-Login: tengkuizdihar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Scout Runtime is described to be `woken-up` and `trying to build` over and over again. Using `sudo nixos-rebuild boot -vvvv` will generate this message as soon as it's building `scout runtime`, which is suspected to have some connection with the steam package.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Upgrade your nix-channel into the currently latest hash. The hash is noted in the additional context below.
2. Rebuild using `sudo nixos-rebuild boot -vvvv`

### Expected behavior
For the scout runtime to be built normally and so the rebuild can finish.

### Additional context
If it's helping, this is the latest nix configuration that I use to build my nixos.

https://gitlab.com/tengkuizdihar/dotfile


This is the message that's repeated over and over again.

```
building of '/nix/store/j789s0c489fl9vp7kxa4gslw08rjsdbq-scout-runtime-0.20210906.1.tar.gz.drv': woken up
building of '/nix/store/j789s0c489fl9vp7kxa4gslw08rjsdbq-scout-runtime-0.20210906.1.tar.gz.drv': trying to build
locking path '/nix/store/g9kbdw2c40pxzcgd0zh29i32y0jrka3g-scout-runtime-0.20210906.1.tar.gz'
wait for a while
waiting for children
sleeping 4 seconds
waiting for children
sleeping 1 seconds
```

This is the nixpkgs commit hash that I get from `readlink /nix/var/nix/profiles/per-user/root/channels/nixos`.

```
/nix/store/4blq9kjbj56rpdps60dcjlkk5srq9gx0-nixos-21.05.3709.781b1f8e3a2/nixos
```

### Notify maintainers
@TredwellGit simply because they are the latest person who's commiting into https://github.com/NixOS/nixpkgs/blob/master/pkgs/games/steam/runtime.nix.

### Metadata
This is the result of `nix-shell -p nix-info --run "nix-info -m"`.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.66, NixOS, 21.05.3294.3397f0ede9e (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.05.3709.781b1f8e3a2"`
 - channels(notroot): `"nixos-21.05.3709.781b1f8e3a2, nixpkgs-21.11pre320922.ee084c02040"`
 - nixpkgs: `/home/notroot/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141053
