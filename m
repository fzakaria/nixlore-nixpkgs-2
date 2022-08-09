From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: prusa-slicer: build failure since staging-next 2022-07-29
Date: Tue, 09 Aug 2022 16:03:15 +0000
Message-ID: <185808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185808
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build `prusa-slicer` with current master

### Build log
[build log on hydra](https://hydra.nixos.org/build/186156640)

### Additional context
I did a `git bisect --first-parent` and found #183748 (with commit a0ebaa74318ec9a9e3cdb561c1b4ecce79e0054c) to be the first bad commit. Looking through the commits on that staging-next run, I tried reverting e682dd84cff5d2420fcc0a40508557477f6cc9d3 and could build prusa-slicer again.

So it seems to be a regression caused in `binutils-wrapper` 

### Notify maintainers
@Artturin (author of commit)
@vcunat (staging-next run)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.56, NixOS, 22.11 (Raccoon), 22.11.20220729.99d2206`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185808
