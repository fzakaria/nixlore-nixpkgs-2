From: "MikhailKandel" <MikhailKandel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clang-tools-13 doesn't point to a clangd binary
Date: Mon, 22 Nov 2021 09:08:04 +0000
Message-ID: <146977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146977
X-GitHub-Login: MikhailKandel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

clangd is a popular language server for C++ codes and provides linting for C++ programs compiled with a variety of compilers (such as clang,gcc,icc).

In the installed package the last line of clangd points to a binary that isn't deployed?

exec -a "$0" /nix/store/1f8vwdir1p2z48ppqm6zcm29y73r2q1x-clang-13.0.0/bin/$(basename $0) "$@"

The file indeed doesn't exist, is it actually installed as part of clang-tools? How do we get it?

### Steps To Reproduce
Install clang-tools (13)

`nix-env -iA nixpkgs.clang-tools`

run clangd

`clangd`

get

`/home/foo/.nix-profile/bin/clangd: line 27: /nix/store/1f8vwdir1p2z48ppqm6zcm29y73r2q1x-clang-13.0.0/bin/clangd: No such file or directory`

### Expected behavior
clangd should run, just like in the previous version 12 package

### Screenshots

### Additional context

### Notify maintainers

Andreas Herrmann <andreash87@gmx.ch>

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-1098-gcp, Ubuntu, 16.04.7 LTS (Xenial Xerus)`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.3.17`
 - channels(root): `"nixpkgs-21.03pre248787.7ad5e816fab"`
 - channels(mkandel): `"nixos-21.11pre332033.715f6341195, nixpkgs-21.11pre332842.8afc4e54366"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146977
