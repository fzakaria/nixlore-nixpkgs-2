From: "Staff-d" <Staff-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: snaps created with snapTools.makeSnap are broken if used with snapd >=2.36
Date: Thu, 15 Oct 2020 16:41:44 +0000
Message-ID: <100618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100618
X-GitHub-Login: Staff-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Installing snaps created with `snapTools.makeSnap` is not possible with a snap version >= 2.36.  Trying to do so results in the following error message:

```
$ snap install ./result --dangerous
error: cannot read snap file: layout "/nix" defines a new top-level directory
       "/nix"
```

This behaviour is expected and documented [here](https://snapcraft.io/docs/snap-layouts) under `New entries in / (root)`.
> Layouts cannot currently create new top-level files or directories.

**To Reproduce**
Steps to reproduce the behavior:
1. Install snapd with a version >= 2.36
2. Build a snap using `snapTools`, e.g. the one from the [manual](https://nixos.org/manual/nixpkgs/unstable/#ssec-pkgs-snapTools-build-a-snap-hello)
3. Try to install the resulting snap using `snap install ./result --dangerous`

**Expected behavior**
I expect to be able to install the created snap without error.

**Screenshots**
None

**Additional context**
```
$ snap --version
snap       2.46.1+18.04
snapd      2.46.1+18.04
series     16
linuxmint  19.1
kernel     4.15.0-118-generic
```

**Notify maintainers**
@grahamc (according to git-blame)


**Metadata**
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-118-generic, Linux Mint, 19.1 (Tessa)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(user): `"nixpkgs-20.09pre239103.c5815280e92"`
 - nixpkgs: `/home/user/.nix-defexpr/channels/nixpkgs`

```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/100618
