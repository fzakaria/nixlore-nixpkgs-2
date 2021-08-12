From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libbluray fails to build when withJava is true
Date: Thu, 12 Aug 2021 19:01:52 +0000
Message-ID: <133652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133652
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`libbluray` fails to build when the `withJava` argument is set to `true` because `BDJ-JARFILE-path.patch` fails to apply.

`libbluray` has some significant reverse-dependencies, including `firefox`, `gnome-shell` and `dropbox`, due to its direct reverse-dependency on `gvfs`.

### Steps To Reproduce
```shellsession
$ cd $(mktemp -d)
$ cat >config.nix <<EOF
{
  packageOverrides = super: {
    libbluray = super.libbluray.override {
      withJava = true;
    };
  };
}
EOF
$ mkdir overlays
$ NIXPKGS_CONFIG=$PWD/config.nix 
$ NIX_PATH=nixpkgs-overlays=$PWD/overlays:$NIX_PATH
$ REVISION=6525bbc06a39f26750ad8ee0d40000ddfdc24acb
$ nix-build -A libbluray https://github.com/NixOS/nixpkgs/archive/$REVISION.tar.gz
these derivations will be built:
  /nix/store/96qmbz1ik0qp3d8bsjw3hhm0rhplqyq6-libbluray-1.3.0.drv
building '/nix/store/96qmbz1ik0qp3d8bsjw3hhm0rhplqyq6-libbluray-1.3.0.drv'...
unpacking sources
unpacking source archive /nix/store/mlnbr83kmab02nyba2x2a9r2c2sfh1gy-libbluray-1.3.0.tar.bz2
source root is libbluray-1.3.0
setting SOURCE_DATE_EPOCH to timestamp 1617632001 of file libbluray-1.3.0/src/libbluray/bluray-version.h
patching sources
applying patch /nix/store/iygrcikrrvd467fcbwjb86qlpksxbq9s-BDJ-JARFILE-path.patch
patching file configure.ac
Hunk #1 succeeded at 279 with fuzz 2 (offset 51 lines).
patching file src/libbluray/bdj/bdj.c
Hunk #1 FAILED at 478.
1 out of 1 hunk FAILED -- saving rejects to file src/libbluray/bdj/bdj.c.rej
builder for '/nix/store/96qmbz1ik0qp3d8bsjw3hhm0rhplqyq6-libbluray-1.3.0.drv' failed with exit code 1
error: build of '/nix/store/96qmbz1ik0qp3d8bsjw3hhm0rhplqyq6-libbluray-1.3.0.drv' failed
```
### Additional context
This is a result of this commit:
```
commit f50fa1aca14268a5ac9a0c9e5ef8d8f3febe206a
Author: R. RyanTM <ryantm-bot@ryantm.com>
Date:   Thu Apr 29 19:59:31 2021 +0000

    libbluray: 1.2.1 -> 1.3.0
```
### Notify maintainers
@abbradar @ryantm

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.122, NixOS, 20.09.4393.068984c00e0 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-20.09.4393.068984c00e0"`
 - channels($USER): `"nixpkgs-21.11pre308167.9df2cb074d7"`
 - nixpkgs: `$HOME/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [libbluray]
# a list of nixos modules affected by the problem
module: []
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/133652
