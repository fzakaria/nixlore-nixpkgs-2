From: "seanparsons" <seanparsons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packages from `nodePackages_latest` don't result in executables in $PATH.
Date: Wed, 10 Nov 2021 23:08:58 +0000
Message-ID: <145432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145432
X-GitHub-Login: seanparsons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A shell including packages from `nodePackages_latest` like `yarn` or `pnpm` don't result in executables on the path the way `nodePackages` does.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `nix-shell -p nodePackages_latest.yarn --run "yarn --version"`

### Expected behavior
I would expect to see the version number of yarn instead of `/tmp/nix-shell-433770-0/rc: line 1: yarn: command not found`.

### Additional context
This works find if `nix-shell -p nodePackages.yarn --run "yarn --version"` is run instead.

I stumbled on this earlier but I'm not entirely certain if it's related: https://github.com/NixOS/nixpkgs/pull/142915

### Notify maintainers
Apologies @marsam if you're not the most appropriate person to pull into this!

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.76, NixOS, 21.05.3990.372e59d2af7 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.05.3990.372e59d2af7, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/145432
