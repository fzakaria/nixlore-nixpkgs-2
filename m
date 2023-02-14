From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: spotify (failed to create symbolic link)
Date: Tue, 14 Feb 2023 16:13:10 +0000
Message-ID: <216330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216330
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *spotify*

### Build log


```console
$ NIXPKGS_ALLOW_UNFREE=1 nix-build -A spotify
this derivation will be built:
  /nix/store/aqnj1f84mzsghzdbigj38740jmhv34s0-spotify-1.1.84.716.gc5f8b819.drv
building '/nix/store/aqnj1f84mzsghzdbigj38740jmhv34s0-spotify-1.1.84.716.gc5f8b819.drv'...
unpacking sources
Parallel unsquashfs: Using 16 processors
32 inodes (2300 blocks) to write
created 31 files
created 11 directories
created 1 symlink
created 0 devices
created 0 fifos
created 0 sockets
created 0 hardlinks
patching sources
configuring
no configure script, doing nothing
building
no Makefile or custom buildPhase, doing nothing
installing
ln: failed to create symbolic link './spotify': File exists
error: builder for '/nix/store/aqnj1f84mzsghzdbigj38740jmhv34s0-spotify-1.1.84.716.gc5f8b819.drv' failed with exit code 1;
       last 10 log lines:
       > created 0 fifos
       > created 0 sockets
       > created 0 hardlinks
       > patching sources
       > configuring
       > no configure script, doing nothing
       > building
       > no Makefile or custom buildPhase, doing nothing
       > installing
       > ln: failed to create symbolic link './spotify': File exists
       For full logs, run 'nix log /nix/store/aqnj1f84mzsghzdbigj38740jmhv34s0-spotify-1.1.84.716.gc5f8b819.drv'.
```

### Additional context

It was building with a few commits behind, but there were no updates to the `spotify` package, so I'm not sure why it fails now.

### Notify maintainers

@eelco @ftrvxmtrx @sheenobu @mudri @timokau @ma27 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.9, NixOS, 23.05 (Stoat)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixos-22.05pre343321.78cd22c1b86"`
 - channels(gvolpe): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216330
