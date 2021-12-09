From: "magthe" <magthe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NIX_PATH not set after upgrade to 21.11 / 2.4 (single-user installation on ArchLinux)
Date: Thu, 09 Dec 2021 06:29:10 +0000
Message-ID: <149791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149791
X-GitHub-Login: magthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After upgrading to 21.11 I started seeing the error

```
error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I)
```

when starting nix shells in all my dev projects where I use nix and `niv`. I didn't see this prior to the upgrade. Manually setting the value of `NIX_PATH` via `export NIX_PATH=/home/magnus/.nix-defexpr/channels` resolves the issue

There's a discussion at https://discourse.nixos.org/t/where-is-nix-path-supposed-to-be-set/16434

### Steps To Reproduce
Steps to reproduce the behavior: (not verifiied, but it's what I did on my system)
1. Install nix 21.05 on a Linux distro in single-user mode, verify that nix-shell works in dev project with nix and `niv`
2. Run `nix-channel --remove nixpkgs`
3. Run `nix-channel --add https://channels.nixos.org/nixos-21.11 nixpkgs` followed by `nix-channel --update` and `nix-env --upgrade`
4. Enter a nix-shell in a dev project with nix and `niv`

### Expected behavior
Same behaviour as before the upgrade, that no error is reported.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[I] ➜ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.6-arch2-1, Arch Linux, noversion`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(magnus): `"aws-helpers, dhall-compose, nixpkgs-21.11.334027.e34c5379866, z-arthur, z-dhall-compose, nixos-21.05-21.05.2001.d4590d21006"`
 - nixpkgs: `/home/magnus/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/149791
