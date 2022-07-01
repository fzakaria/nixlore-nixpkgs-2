From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: HDFView: exits immediately with non-zero code
Date: Fri, 01 Jul 2022 12:22:56 +0000
Message-ID: <179793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179793
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:

```console
❯ nix shell github:NixOS/nixpkgs/release-22.05#hdfview
~
❯ HDFView
~ took 3s
❯ echo $?
1
❯ HDFView ~/Downloads/megadepth-undistorted/phoenix/S6/zl548/MegaDepth_v1/0162/dense0/depths/3322699614_f7185529cf_o.h5
~
❯ echo $?
1
```

### Expected behavior

- Expected `$?` to be `0`
- Expected hdfview gui to appear

### Additional context

Strace: https://gist.github.com/86d96f6deb66a3e0a4cf826cbe228238

### Notify maintainers

No maintainers listed.
We may need to either find a maintainer or abandon the package.

### Metadata

```console
❯ nix flake info github:NixOS/nixpkgs/release-22.05
Resolved URL:  github:NixOS/nixpkgs/release-22.05
Locked URL:    github:NixOS/nixpkgs/83693f62aa580d73e7fd0029a3e55acc5c874f7a
Path:          /nix/store/i0whm2qj9im2ll7zg0g0829b6i28aa42-source
Revision:      83693f62aa580d73e7fd0029a3e55acc5c874f7a
...
❯ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/ym48rw2727g45akp4bd6bgng9wwil5y5-nix-info
copying path '/nix/store/ym48rw2727g45akp4bd6bgng9wwil5y5-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.47, NixOS, 22.05 (Quokka), 22.05.20220621.28cc7e1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(ss): `"nixgl"`
 - channels(root): `"nixgl, nixos-21.05.2132.733682c3292"`
 - nixpkgs: `/etc/nixpkgs/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/179793
