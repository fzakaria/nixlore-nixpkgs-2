From: "tmuehlbacher" <tmuehlbacher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Emacs creates native-lisp directories unconditionally
Date: Mon, 07 Aug 2023 19:53:19 +0000
Message-ID: <247804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247804
X-GitHub-Login: tmuehlbacher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Emacs will try to create a directory structure like
`share/emacs/native-lisp/29.1-ef7c54ae/` for every path in
`$NIX_PROFILES`. This seems to be because of the code in
`pkgs/applications/editors/emacs/site-start.el`.

On NixOS, the `NIX_PROFILES` environment variable may contain invalid
paths, for example `~/.nix-profile` may not exist. This causes Emacs to
create the full directory structure for that path. This also causes
issues if Nix afterwards wants to create `~/.nix-profile` as a symlink
but it already exists as a directory.

### Steps To Reproduce

```console
$ for i in $NIX_PROFILES; do file $i; done
/run/current-system/sw: symbolic link to /nix/store/d2p2vm19a44pf51c4pcjcw8p9hliv6x4-system-path
/nix/var/nix/profiles/default: symbolic link to /nix/var/nix/profiles/per-user/root/profile
/etc/profiles/per-user/tom: symbolic link to /etc/static/profiles/per-user/tom
/home/tom/.nix-profile: cannot open `/home/tom/.nix-profile' (No such file or directory)

$ emacs
C-x C-e

$ for i in $NIX_PROFILES; do file $i; done
/run/current-system/sw: symbolic link to /nix/store/d2p2vm19a44pf51c4pcjcw8p9hliv6x4-system-path
/nix/var/nix/profiles/default: symbolic link to /nix/var/nix/profiles/per-user/root/profile
/etc/profiles/per-user/tom: symbolic link to /etc/static/profiles/per-user/tom
/home/tom/.nix-profile: directory
```

### Expected behavior

The code in `site-start.el` should filter `NIX_PROFILES` down to only
paths that already exist.

### Additional context

Ideally, `NIX_PROFILES` would only include paths that exist in the first
place, but this is not the case. #241518 also seems related.

### Notify maintainers

@AndersonTorres
@adisbladis
@atemu
@jwiegley
@lovek323
@matthewbauer

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.8, NixOS, 23.11 (Tapir), 23.11.20230807.5a8e924`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247804
