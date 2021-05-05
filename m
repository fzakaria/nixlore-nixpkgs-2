From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Content addressed mailutils fails to build
Date: Wed, 05 May 2021 15:55:07 +0000
Message-ID: <121813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121813
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

After switching my NixOS configuration to use `contentAddressedByDefault = true;` the rebuild failed at rebuilding `mailutils`.
Trying to rebuild again (continuing at `mailutils` again) caused the same issue.

Tried `nix-build --experimental-features 'ca-references ca-derivations nix-command' -A mailutils` after setting `__contentAddressed = true;` in my local nixpkgs clone, and that has worked without errors.

I've uploaded the log of `nix-build` to https://gist.github.com/SFrijters/a4feb2f618c1cc4281e77782fb78a293 . ~The `nixos-rebuild` has triggered a rebuild of other packages so I don't have a failing log available (yet).~
EDIT: gist updated with nixos-rebuild log. Looks like there is a difference / error in the `guile-tools` detection.

@regnat has been able to reproduce this (non-deterministically), so I'm curious what his easy reproducer is.

**To Reproduce**
Steps to reproduce the behavior:
1. Easy reproducer TBD

**Expected behavior**
Package should build.

**Additional context**
Add any other context about the problem here.

**Metadata**
```
$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/y2g5n52pljrmi7sy771njs1s8n58fjz3-bash-interactive-4.4-p23-dev
copying path '/nix/store/y2g5n52pljrmi7sy771njs1s8n58fjz3-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.14, NixOS, 21.05.20210504.8a249aa (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210503_6d2553a`
 - channels(frijters): `""`
 - channels(root): `"nixos, nixos-unstable-20.09pre225264.683c68232e9"`
 - nixpkgs: `/etc/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
    - mailutils
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121813
