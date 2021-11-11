From: "dcbaker" <dcbaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libpkgconf does not install pkg-config files
Date: Thu, 11 Nov 2021 23:56:14 +0000
Message-ID: <145565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145565
X-GitHub-Login: dcbaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A libpgkconf.pc file should be installed, but is not. This file is generated and installed by both the autotools and meson build systems, so it seems like it's getting lost somewhere along the way in the nix packaging process

### Steps To Reproduce
Steps to reproduce the behavior:
1. install libpkgconf
2. pkg-config libpkgconf --exists

### Expected behavior
the pkg-config file to be installed and be usable


### Notify maintainers
@zaninime 


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.16, NixOS, 21.05.4029.ce48bcdde86 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"home-manager-21.05, nixos-21.05.4029.ce48bcdde86, nixos-hardware, nixos-unstable-21.11pre328987.c935f5e0add"`
 - channels(dylan): `""`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/145565
