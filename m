From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: When using pkgs.fetchgit with an SSH URL: "error: cannot run ssh: No such file or directory"
Date: Sat, 08 Oct 2022 18:57:42 +0000
Message-ID: <195117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195117
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
See title.

### Steps To Reproduce
```
$ nix-build -E 'with import <nixpkgs> {}; pkgs.fetchgit { url = "git@github.com:nixos/nix.git"; }'       
these derivations will be built:
  /nix/store/z5bp1jslnim2a54hhixw5fdy86wkc745-nix.drv
building '/nix/store/z5bp1jslnim2a54hhixw5fdy86wkc745-nix.drv'...
exporting git@github.com:nixos/nix.git (rev HEAD) into /nix/store/4i4cgg10d8g6nfvm56j7av37g8363k4b-nix
Initialized empty Git repository in /nix/store/4i4cgg10d8g6nfvm56j7av37g8363k4b-nix/.git/
error: cannot run ssh: No such file or directory
fatal: unable to fork
error: cannot run ssh: No such file or directory
fatal: unable to fork
error: cannot run ssh: No such file or directory
fatal: unable to fork
error: cannot run ssh: No such file or directory
fatal: unable to fork
Unable to checkout HEAD from git@github.com:nixos/nix.git.
builder for '/nix/store/z5bp1jslnim2a54hhixw5fdy86wkc745-nix.drv' failed with exit code 1
error: build of '/nix/store/z5bp1jslnim2a54hhixw5fdy86wkc745-nix.drv' failed
```
### Expected behavior
Nix should be able to fetch the repo.

### Additional context
I'm using an SSH url because the repo I'm trying to fetch is private, but this error appears to be reproducible with any SSH url pointing anywhere.

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-47-generic, Ubuntu, 22.04.1 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixpkgs-22.11pre415372.7b06206fa24"`
 - channels(jude): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/195117
