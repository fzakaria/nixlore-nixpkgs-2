From: "jonas-schievink" <jonas-schievink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Qemu documentation is installed into `share/doc/index.html`, creating conflicts
Date: Mon, 15 Jun 2020 13:51:35 +0000
Message-ID: <90486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90486
X-GitHub-Login: jonas-schievink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The `qemu` derivation installs its HTML documentation directly as `/share/doc/index.html`, cluttering the shared namespace. This can cause file conflicts with packages that have the same bug.

**To Reproduce**
Steps to reproduce the behavior:
1. Install `qemu`
2. `/nix/store/vzs935i92wfpspkfv04brs6hik4bbm6g-qemu-5.0.0/share/doc/index.html` exists (or similar).

**Expected behavior**
The documentation should be installed in a `qemu` subdirectory.

**Notify maintainers**

@edolstra

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.14-arch1-1, Arch Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixpkgs-20.03pre203598.f97746ba272"`
 - channels(jonas): `"home-manager, nixpkgs-20.09pre229671.9d0c3ffe678"`
 - nixpkgs: `/home/jonas/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- qemu
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90486
