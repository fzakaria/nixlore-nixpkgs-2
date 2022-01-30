From: "andreoss" <andreoss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `boot.initrd.verbose` does not affect stage-2, no way to reduce output of stage-2
Date: Sun, 30 Jan 2022 03:34:23 +0000
Message-ID: <157349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157349
X-GitHub-Login: andreoss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`boot.initrd.verbose` only works for `stage-1`, not `stage-2`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set  `boot.initrd.verbose = false;`
2. No verbose output in stage-1
3. Still verbose output in stage-2

### Expected behavior
Stage-2 output should not be verbose.

### Additional context
May be the reason for this is that `stage-2` is not exactly `initrd`,
in that case maybe other parameter should affect output of stage-2 (i.e `boot.stage-2.verbose`)?

### Notify maintainers

### Metadata
```console
 nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/fwjba5s3bxmm68m19rks3gv5fajz6d37-bash-interactive-5.1-p12-dev
copying path '/nix/store/fwjba5s3bxmm68m19rks3gv5fajz6d37-bash-interactive-5.1-p12-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.16-lqx2, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - channels(a): `"home-manager, nixos-22.05pre346004.5aaed40d22f, nixos-unstable-22.05pre346004.5aaed40d22f"`
 - channels(root): `"nixos-22.05pre349657.5bb20f9dc70"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157349
