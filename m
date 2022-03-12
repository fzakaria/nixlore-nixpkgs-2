From: "LukeSkyw" <LukeSkyw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fuse2fs is missing from the e2fsprogs package.
Date: Sat, 12 Mar 2022 18:24:59 +0000
Message-ID: <163881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163881
X-GitHub-Login: LukeSkyw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
fuse2fs is missing from the e2fsprogs package.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install e2fsprogs
2. fuse2fs utility not installed

### Expected behavior
fuse2fs is part of the e2fsprogs repository: https://git.kernel.org/pub/scm/fs/ext2/e2fsprogs.git/tree/configure#n11411
and should be installed with the package.

### Screenshots
NA

### Additional context
@Artturin found out that to have fuse2fs only requires adding the fuse library to buildInputs. But it increase the size of the packages from 22M to 36M.
Another solution would be to have a dedicated fuse2fs package like arch: https://archlinux.org/packages/core/x86_64/fuse2fs/

### Notify maintainers
@edolstra

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/q124axggd6wl6fh9508sxgkknkifrl0z-nix-info
copying path '/nix/store/q124axggd6wl6fh9508sxgkknkifrl0z-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.0-30-generic, Ubuntu, 21.10 (Impish Indri)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.7.0`
 - channels(user): `"nixpkgs"`
 - nixpkgs: `/home/user/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/163881
