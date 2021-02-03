From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bash_5 fails to build on master
Date: Wed, 03 Feb 2021 20:22:59 +0000
Message-ID: <111805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111805
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Building `bash_5` on master fails.

```
configure: WARNING: unrecognized options: --disable-static
building
build flags: -j16 -l16 SHELL=/nix/store/cwnwyy82wrq53820z6yg7869z8dl5s7g-bash-4.4-p23/bin/bash
cd . && autoconf
/nix/store/cwnwyy82wrq53820z6yg7869z8dl5s7g-bash-4.4-p23/bin/bash: autoconf: command not found
make: *** [Makefile:785: configure] Error 127
builder for '/nix/store/p18w1g4qspagb22qn7i4lijjgkhrgk2m-bash-5.1-p4.drv' failed with exit code 2
error: build of '/nix/store/p18w1g4qspagb22qn7i4lijjgkhrgk2m-bash-5.1-p4.drv' failed
```

I checked the [commit history](https://github.com/NixOS/nixpkgs/commits/nixpkgs-unstable/pkgs/shells/bash/5.1.nix), and going back to 7bc70734309575715c5b3b8c6018a73027e90d5a works.

**To Reproduce**

1. Check out nixpkgs at `77da66eb12c3ff302dd99de2d66fc09e3e902435` (master as of writing)
2. `nix-build -A bash_5`

**Expected behavior**

`bash_5` should build successfully.

**Notify maintainers**

@peti @dtzWill

**Metadata**

```yaml
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.10-arch1-1, Arch Linux, noversion`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(austin): `"home-manager, nixpkgs-21.03pre267793.5c7a370a208"`
 - nixpkgs: `/home/austin/.nix-defexpr/channels/nixpkgs`
 ```

Maintainer information:

```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - bash_5
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/111805
