From: "dev-null-undefined" <dev-null-undefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jetbrains-jdk: generates link to non-existing file
Date: Sat, 14 Jan 2023 20:11:40 +0000
Message-ID: <210753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210753
X-GitHub-Login: dev-null-undefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be related to PR #196738
@GenericNerdyUsername 

### Steps To Reproduce
Steps to reproduce the behavior:
1. build jetbrains.jdk from master branch (`nix build github:nixos/nixpkgs/master#jetbrains.jdk`)
2. check the result share directory (`ls -al ./result/share`)
3. check the state of the man link (`file ./result/share/man`)

### Result
```
> nix build github:nixos/nixpkgs/master#jetbrains.jdk
> ls -al ./result/share
total 4
dr-xr-xr-x 1 root root  6 Jan  1  1970 .
dr-xr-xr-x 1 root root 58 Jan  1  1970 ..
lrwxrwxrwx 9 root root 18 Jan  1  1970 man -> ../lib/openjdk/man
> file ./result/share/man
./result/share/man: broken symbolic link to ../lib/openjdk/man
```

### Additional context
This will result into build error if used on nixos system with enabled man pages
```
error: not a directory: `/nix/store/8jisvf3cvgywicdqals4hlqvdijahx2b-jetbrains-jdk-jcef-17.0.5-b653.14/share/man'
```
last line of trying to rebuild the system

### Expected behavior 
Either working link to man page or at non at all.

### Metadata
 
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.3, NixOS, 23.05 (Stoat), 23.05.20230112.0f213d0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/gzqnnz0zg7flfvja78359fsvs5bvw51s-source
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210753
